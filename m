Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831344;
	b=AqTtdiY+bd9ndP+MLD53JHWATJjVEcFZdR2EGzYqvfqgIgKaPFUbYKN3bYcIhzg8Gq9s
	 qBIlNzDZ0aEjbQ4VHlo5/614YcYKptrgqYzFSYjJFHurtUJqXlIdq0GQOwZ7h7MP53qms
	 x0UWUWesw6FcpBgk10MLswLkxCMIVqUud23dZ2NHD6ZwQYV/4EP+6WP8AqQfXAYKQiG1N
	 QMIj9m5wqEhccxzfvakLi5nOCcR744Ip9KGjs6JqQnfVoTtEm7QOiEBM7VxGTd7KOHVGI
	 yDHHjAgKmEVQwKEKpIvOFfTkgWrmFDX87CT9SHj3bvXyQ4cAsef2KoXeciGx2//y8eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831344;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWYByaYWUZSeZWHVpL9Q8YBuWyQISNsXtnZaBMsGnBU=;
	b=V5UYwrpvCEeGc0rZG+C4ulIiUYjCraiDgCc4R65gMT40FjGcUNC6w+5tQVkOqpcs7zCB
	 SA2QqXqZuXtrNliP2apYrRSuHV70d9YEQF3FfKtaLjrPV+/yLGRpbo8m4B5xaqYDfYqre
	 3oqiaQoLKrn8rA2w/Y9sitaw8VeXwk74Cpi16O5hUvU5VJw9Wa3m1rCI89xSjEg/yKB3g
	 qHrQVkK+TiGtClgsjqNEQ9OKYIqWjxPGiFmkxXqS8M2rmce0tOMuiXR6DXFBpUVi6MjXK
	 MG30+cAdpq/pFyS5q9bjgoPJpZIZLFBToiWx0+IT55l/lbWTi+l0NlzB3Ue+CFWzbVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8+qlyVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916E0606A31A
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 05:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8+qlyVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5395C1F000D9;
	Mon, 21 Dec 2026 05:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831344;
	bh=pWYByaYWUZSeZWHVpL9Q8YBuWyQISNsXtnZaBMsGnBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N8+qlyVVv42HpBQbQDGs8GLG6P8072/f/3sN5FZgMuxRpT6lyckKj3idnW2kttE6S
	 RgYhICTKu6SCRuuBgxgL2kjgIil2nAQFwPcyTqPYQUldDHwQzICsC7S4Jpbh2AU8lq
	 2vGXhkSemsxs1P+atidJHu/aFhlXcP9fgq35TWS60NOASltuy6qJTekeI0RbOX8i07
	 okyq+ZPgSV+CbwMQAIeJq1NJyCuKXwrulldIQU+uCPmgJk0pNzLjLB/xnSWzNkEyBK
	 0QDHY7mxb+nGvWX5IKzJnVcpEhBCT0aQWfVx+2rqy6q4yXJCkzaByNYTce5pWPxHFb
	 DOdS9Lt9xXjMg==
Message-ID: <sashiko-outbox-280973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: fcoe: call fcoe_dev_cleanup() outside
 fcoe_config_mutex in fcoe_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179782980660.186134.3606305206271049265@whu.edu.cn>
References: <179782980660.186134.3606305206271049265@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 05:35:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: fcoe: unresolved rtnl_mutex vs fcoe_config_mutex AB-BA
  lock inversion
--

commit 19eb5e737986710243ec01215cd20d59cb211b70
Author: Keqin Zhang <2024302183046@whu.edu.cn>

scsi: fcoe: call fcoe_dev_cleanup() outside fcoe_config_mutex in fcoe_exit()

This commit moves fcoe_dev_cleanup() before mutex_lock(&fcoe_config_mutex)
in fcoe_exit() to avoid a self-deadlock when unregister_netdevice_notifier()
replays NETDEV_UNREGISTER into fcoe_device_notification().

> diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
> index a2cf65fac2970..f7cf5546a3aa6 100644
> --- a/drivers/scsi/fcoe/fcoe.c
> +++ b/drivers/scsi/fcoe/fcoe.c
> @@ -2492,10 +2492,10 @@ static void __exit fcoe_exit(void)
>  	struct fcoe_port *port;
>  	unsigned int cpu;
> =20
> -	mutex_lock(&fcoe_config_mutex);
> -
>  	fcoe_dev_cleanup();
> =20
> +	mutex_lock(&fcoe_config_mutex);
> +
>  	/* releases the associated fcoe hosts */
>  	rtnl_lock();
>  	list_for_each_entry_safe(fcoe, tmp, &fcoe_hostlist, list) {

[Severity: High]
Does moving fcoe_dev_cleanup() here leave an ABBA deadlock between
rtnl_mutex and fcoe_config_mutex, and open a new concurrent deadlock window
during fcoe_exit()?

fcoe_dev_cleanup() calls unregister_netdevice_notifier(), which holds
pernet_ops_rwsem and rtnl_mutex while replaying NETDEV_UNREGISTER into
fcoe_device_notification(), taking fcoe_config_mutex.  Since fcoe_wq stays
active until destroy_workqueue() later in fcoe_exit(), this can race:

CPU0                              CPU1
----                              ----
lock(&rtnl_mutex)
                                  lock(&fcoe_config_mutex)
lock(&fcoe_config_mutex)
                                  lock(&rtnl_mutex)

 *** DEADLOCK ***

CPU0: fcoe_exit() -> fcoe_dev_cleanup() -> unregister_netdevice_notifier()
      -> fcoe_device_notification()
CPU1: fcoe_destroy_work()

When this hits, rtnl_mutex is held indefinitely and wedges system-wide
network configuration.  The opposite fcoe_config_mutex -> rtnl_mutex order
also remains right below in fcoe_exit(), in fcoe_init() across
fcoe_dev_setup(), and in the other configuration/vport paths.

As a result, lockdep still reports a circular dependency, and the runtime
NETDEV_UNREGISTER deadlock from 7eccdf005b2f ("scsi: fcoe: open-code
fcoe_destroy_work() for NETDEV_UNREGISTER") stays unfixed.

Resolving this requires enforcing a consistent rtnl_mutex ->
fcoe_config_mutex ordering across fcoe_init(), fcoe_exit(), and all
configuration/destroy/vport paths, or avoiding fcoe_config_mutex in
fcoe_device_notification().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782980660.186134=
.3606305206271049265@whu.edu.cn?part=3D1
