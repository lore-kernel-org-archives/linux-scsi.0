Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066687;
	b=lxttCwqccpXTsbprTQy2bH6yTEvxGcZYktyZe7CdnNSwhv6Z3DLrmVXb4/C08SySArQw
	 d7fjht9+3cfBTslMDFR9YzXQt0tx9CYNCy6f/kZ2WtmtshC/bsHj1rTC5ky5ua9L9/+sg
	 aOKFHBuOeHemEjxsEGOFTM0KFNJU6k+bAZCCDb3hdMTFqb6sIu3h+5F4o3kxgUanBN0a4
	 GcqU5Ef+1wt0XydNQvb1KlzufTmDxYRkaQppKO6pA7b5+dPUGzo+NkMD7Jyig5G1oTfvL
	 WjSpk/9rue3WL81g+JwQZlpXqDzAdYW7lq4EhSLZNzOwIQX/nj1ejVjwk98okq8Wb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qxn8j3gMfuXpqC2SRcZR+L9/tHqm4MnAoMolKvIPOqM=;
	b=Tbr+3bzwn7Y8PiCAh4+7Avg0DxlFDHH2Hm7ndZfuOu3NKac827Nsuv326dbFJhHIJ984
	 zyDzgSxEZD5v3F1Zw0K9sHDbsGI9HjCEm2pkWRmrgZrfyHsiH0v6BYotmQoxe10gL9M0S
	 2cAmaE7tuyJWKk6uOCBJxUjlibY5wF6D5inFeu8b7SlRt5+WV0CAbVW2VP13xqIUWp+0l
	 DneufPHbLuT0B6etHT04wepb4iY618LA0AaV5nYZHsg4RUgHfH/G3QaSxEAXQDmh5Bzsy
	 LJM4lW7XIZlDN95CenUSAmP/Ayi9QNUXGAKkPJov0UDIwlKMqGvObwiTkXmYhKNCi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/jsMlWW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47BD606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 09:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/jsMlWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9851F00936;
	Sat, 12 Dec 2026 09:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066687;
	bh=Qxn8j3gMfuXpqC2SRcZR+L9/tHqm4MnAoMolKvIPOqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U/jsMlWWcy+DOLk8BsWqhbMuK/jBR+ZkvQ+E9eHNX4gQSsyCfmu1XjUUUj8pQIBv1
	 rWrGPem90c5ETv9EAh8k71GGBNWdA9m+M5FL76t2+2PRP9NvYUjUQPAD9sb227Fkyt
	 ZPkoKKB6OG7yYHOw7eQBwlF/Dz3jTsUfuRjRKpVcbL5M+Q/EEsyzxqQDjAdrv99OTH
	 rh5ViRlTyHEgj0demujavkxlW2+piHbptRCGG3qRIprFW2Mjpi5Bu7z8/ySqbiRWmn
	 wwX455JFzNYtJ3h4ONWrRRRmT0Dig8U79IDGfEAAnrEzLqBQO38DF0gp4sXzbkKhW9
	 Yx10Un2otnwrA==
Message-ID: <sashiko-outbox-265264@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] scsi: qla4xxx: guard and synchronize fw_ddb_index
 during session teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261212084754.58853-1-zihengw03@163.com>
References: <20261212084754.58853-1-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 09:11:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: qla4xxx: stale AEN clears newly reallocated
  ha->ddb_idx_map bit
- [Medium] scsi: qla4xxx: unlocked fw_ddb_index_map publish in
  qla4xxx_session_create()
- [Medium] scsi: qla4xxx: missing login_mutex sync in
  qla4xxx_destroy_fw_ddb_session()
--

commit 545c93810514841c86e419dea4fb842c4535f41f
Author: Ziheng Wei <zihengw03@163.com>

scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown

This commit adds a per-DDB login_mutex and ha->hardware_lock synchronization
around flash DDB login, AEN processing, and session teardown, guards firmwa=
re
mailbox calls against invalid fw_ddb_index values, and removes a post-teard=
own
clear_bit() in qla4xxx_sysfs_ddb_logout_sid().

> diff --git a/drivers/scsi/qla4xxx/ql4_init.c b/drivers/scsi/qla4xxx/ql4_i=
nit.c
> index 301bc09c83650..14ea4ed9aee08 100644
> --- a/drivers/scsi/qla4xxx/ql4_init.c
> +++ b/drivers/scsi/qla4xxx/ql4_init.c

[ ... ]

> @@ -1169,25 +1168,36 @@ int qla4xxx_process_ddb_changed(struct scsi_qla_h=
ost *ha,
>  				uint32_t state, uint32_t conn_err)
>  {
>  	struct ddb_entry *ddb_entry;
> +	struct iscsi_cls_session *cls_sess;
> +	unsigned long flags;
> =20
>  	/* check for out of range index */
>  	if (fw_ddb_index >=3D MAX_DDB_ENTRIES)
>  		goto exit_ddb_event;
> =20
> -	/* Get the corresponging ddb entry */
> +	/* Get the corresponding ddb entry */
> +	spin_lock_irqsave(&ha->hardware_lock, flags);
>  	ddb_entry =3D qla4xxx_lookup_ddb_by_fw_index(ha, fw_ddb_index);
>  	/* Device does not currently exist in our database. */
>  	if (ddb_entry =3D=3D NULL) {
> -		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
> -			   __func__, fw_ddb_index);
> -
>  		if (state =3D=3D DDB_DS_NO_CONNECTION_ACTIVE)
>  			clear_bit(fw_ddb_index, ha->ddb_idx_map);
> +		spin_unlock_irqrestore(&ha->hardware_lock, flags);
> =20
> +		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
> +			   __func__, fw_ddb_index);
>  		goto exit_ddb_event;
>  	}

[Severity: Medium]
Can a stale DDB_DS_NO_CONNECTION_ACTIVE AEN clear a newly allocated bit in
ha->ddb_idx_map here?

qla4xxx_session_destroy() now clears ha->ddb_idx_map unconditionally without
draining queued AENs in ha->aen_q[], so a freed index can be reallocated
before its logout AEN runs.  Holding ha->hardware_lock here does not
synchronize with qla4xxx_get_ddb_index(), which claims a bit without
ha->hardware_lock and sleeps in qla4xxx_req_ddb_entry() while
ha->fw_ddb_index_map[idx] is still INVALID_ENTRY (and qla4xxx_ddb_login_st()
never populates ha->fw_ddb_index_map[] at all).

CPU0 (teardown / create)           dpc_work (stale AEN)
qla4xxx_session_destroy()
  qla4xxx_free_ddb(ha, ddb)
  clear_bit(idx, ha->ddb_idx_map)
qla4xxx_session_create()
  qla4xxx_get_ddb_index()
    test_and_set_bit(idx, ...)
    qla4xxx_req_ddb_entry(...)
                                   qla4xxx_process_ddb_changed(ha, idx, ...)
                                     qla4xxx_lookup_ddb_by_fw_index() -> NU=
LL
                                     clear_bit(idx, ha->ddb_idx_map)
                                       <-- clears new owner's bit

A third caller can then allocate the same index in ha->ddb_idx_map while it
is still live, colliding on firmware DDB ownership and overwriting
ha->fw_ddb_index_map[] entries.

> +	cls_sess =3D ddb_entry->sess;
> +	get_device(&cls_sess->dev);
> +	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> =20
> -	ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
> +	mutex_lock(&ddb_entry->login_mutex);
> +	if (ddb_entry->fw_ddb_index =3D=3D fw_ddb_index &&
> +	    !test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
> +		ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
> +	mutex_unlock(&ddb_entry->login_mutex);
> +	put_device(&cls_sess->dev);

[Severity: Medium]
Can ddb_entry->ddb_change() still race with qla4xxx_destroy_fw_ddb_session()
and trigger a use-after-free?

qla4xxx_remove_adapter() calls qla4xxx_destroy_fw_ddb_session() before
qla4xxx_free_adapter() disables interrupts or destroys ha->dpc_thread.
Unlike qla4xxx_session_destroy() and qla4xxx_sysfs_ddb_logout_sid(),
qla4xxx_destroy_fw_ddb_session() does not set DF_DISABLE_RELOGIN, take
ddb_entry->login_mutex or ha->hardware_lock, or reset
ddb_entry->fw_ddb_index to INVALID_ENTRY before calling qla4xxx_free_ddb()
and iscsi_session_teardown().

CPU0 (adapter remove)              dpc_work (AEN)
qla4xxx_destroy_fw_ddb_session()
  qla4xxx_destroy_ddb()
                                   qla4xxx_process_ddb_changed()
                                     lookup -> ddb_entry
                                     get_device(&cls_sess->dev)
  qla4xxx_free_ddb()
  iscsi_session_teardown()
    destroy session->workq
    kfree(cls_conn), session strs
                                     mutex_lock(&ddb_entry->login_mutex)
                                     fw_ddb_index & flags checks pass
                                     ddb_entry->ddb_change()
                                       <-- use-after-free

get_device(&cls_sess->dev) only pins the outer iscsi_cls_session, not
session->workq, ddb_entry->conn, or the session strings freed synchronously
by iscsi_session_teardown().  When qla4xxx_flash_ddb_change() then queues
work on session->workq or updates parameters via ddb_entry->conn, it hits a
use-after-free.  A concurrent qla4xxx_login_flash_ddb() from
DPC_RELOGIN_DEVICE can also race with qla4xxx_destroy_fw_ddb_session() for
the same reason.

[ ... ]

> diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
> index c9d9fc7c81fb9..539afdc442e43 100644
> --- a/drivers/scsi/qla4xxx/ql4_os.c
> +++ b/drivers/scsi/qla4xxx/ql4_os.c
> @@ -3122,6 +3122,7 @@ qla4xxx_session_create(struct iscsi_endpoint *ep,
> =20
>  	sess =3D cls_sess->dd_data;
>  	ddb_entry =3D sess->dd_data;
> +	mutex_init(&ddb_entry->login_mutex);
>  	ddb_entry->fw_ddb_index =3D ddb_index;
>  	ddb_entry->fw_ddb_device_state =3D DDB_DS_NO_CONNECTION_ACTIVE;
>  	ddb_entry->ha =3D ha;

[Severity: Medium]
Should qla4xxx_session_create() also hold ha->hardware_lock when publishing
ha->fw_ddb_index_map[] and incrementing ha->tot_ddbs?

This patch wraps the matching publication in qla4xxx_login_flash_ddb() with
ha->hardware_lock and has qla4xxx_process_ddb_changed() take
ha->hardware_lock before dereferencing ddb_entry->sess and locking
ddb_entry->login_mutex.  Right below the quoted lines,
qla4xxx_session_create() still publishes without the lock:

drivers/scsi/qla4xxx/ql4_os.c:qla4xxx_session_create() {
    ...
	ha->fw_ddb_index_map[ddb_entry->fw_ddb_index] =3D ddb_entry;
	ha->tot_ddbs++;
}

Without ha->hardware_lock, ha->tot_ddbs++ has a data race with locked updat=
es
in qla4xxx_login_flash_ddb() and qla4xxx_free_ddb().  On weakly-ordered
architectures, a concurrent qla4xxx_process_ddb_changed() can also observe
the published ddb_entry pointer before ddb_entry->sess and
ddb_entry->login_mutex initialization is visible, causing a NULL pointer
dereference in get_device(&cls_sess->dev) or locking an uninitialized mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212084754.5885=
3-1-zihengw03@163.com?part=3D1
