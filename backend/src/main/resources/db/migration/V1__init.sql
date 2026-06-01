create table users (
    id bigserial primary key,
    email varchar(255) not null unique,
    password_hash varchar(255) not null,
    nickname varchar(50) not null unique,
    role varchar(20) not null,
    status varchar(20) not null,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create table posts (
    id bigserial primary key,
    author_id bigint not null references users(id),
    title varchar(200) not null,
    content text not null,
    view_count bigint not null default 0,
    like_count bigint not null default 0,
    dislike_count bigint not null default 0,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    deleted_at timestamptz
);

create table comments (
    id bigserial primary key,
    post_id bigint not null references posts(id),
    author_id bigint not null references users(id),
    parent_id bigint references comments(id),
    content text not null,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    deleted_at timestamptz
);

create table post_reactions (
    id bigserial primary key,
    post_id bigint not null references posts(id),
    user_id bigint not null references users(id),
    reaction varchar(10) not null,
    created_at timestamptz not null default now(),
    constraint uq_post_reactions_post_user unique (post_id, user_id)
);

create table attachments (
    id bigserial primary key,
    owner_id bigint not null references users(id),
    post_id bigint references posts(id),
    comment_id bigint references comments(id),
    original_name varchar(255) not null,
    stored_name varchar(255) not null,
    content_type varchar(100) not null,
    size_bytes bigint not null,
    storage_path varchar(500) not null,
    created_at timestamptz not null default now()
);

create table notifications (
    id bigserial primary key,
    user_id bigint not null references users(id),
    type varchar(50) not null,
    message varchar(500) not null,
    target_url varchar(500),
    read_at timestamptz,
    created_at timestamptz not null default now()
);

create table messages (
    id bigserial primary key,
    sender_id bigint not null references users(id),
    receiver_id bigint not null references users(id),
    content text not null,
    read_at timestamptz,
    created_at timestamptz not null default now()
);

create index idx_posts_created_at on posts(created_at desc);
create index idx_posts_popular on posts(like_count desc, view_count desc, created_at desc);
create index idx_comments_post_parent on comments(post_id, parent_id, created_at);
create index idx_notifications_user_read on notifications(user_id, read_at, created_at desc);
create index idx_messages_receiver_created on messages(receiver_id, created_at desc);
