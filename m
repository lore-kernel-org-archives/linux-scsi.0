Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544881;
	b=3SKUvAER64iR7sDpIhsnodcXRQtlgap63PLW9fSRg2tFvVS19HWVyriF+lan6H+dDF8J
	 RXhm/3YcXBvnbx0QvbGr5YxKs5UUJxsZ7kurkeq/C2PajqbDCRMpQKS+FEhSmuauNnhia
	 P8DUJtErKyXYg3dC2VWqJq6+aEZwlLUKGA52pdIabBDuJpvCwLpMhlDfDLbduhMHrrOCS
	 OkwOuHSBtFzaXAYyIuL8w+GNGVjHzwO3hNcixVx3Bfrk1doFC35/lkrKZtmQg5qBfVM7v
	 x98aNBiDLGJ2rcLx8HkOLCIeIoyPGD9/T9uiqtH/+WFDyClv592ANIAIRrU4UDwvZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RgunN/L5m1SVEeGve7vOQmTZEYOP7gytXqZ8bhU1lBA=;
	b=JpZjKGmUHuwxIfMYdhmyjrETwy7IXxR2XonrsEC5SaEVHp1pMV28NZgXQ48GmYUvsy8Q
	 roPQCzT1XSn3emNgAYsFChY4RHCbPZqVgkgPfWPEHUgzioha/++S3pQ4vFE3iIFUSNUQ6
	 n/i1DYWs+TzP1dkWWmBg8Cq7xW7nt9HDaJfwHLZ1t4upyx3m7m91sh7cBzczR8kyNVcMi
	 p4wQMgzabvls5Fsz53e75vhGS6C1tL9gBGuRGSFte1BtiZ4uMk2MHmXUC6JWqIvTFAsZP
	 zcfMiYQYHwHQp6zx6LYt+PSrhtLuzIL+QZ1b3LRmDdyLMSrvcwbtQPgdeUmRQIiJxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QetbkWah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A2C606A31F
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 08:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QetbkWah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E781F0093B;
	Sun,  6 Dec 2026 08:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796544881;
	bh=RgunN/L5m1SVEeGve7vOQmTZEYOP7gytXqZ8bhU1lBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QetbkWahHRVxeGAgxEcesPxjgnyCEqkSvIjBnqt7/S/sizCsY9CvsZIJOUDSNcPdP
	 Np/KxWpE5t692KpDycWIKKRnSJUKVb5/OcYYJh4sZk5m/dYZmgUNlO9MFD2O+dFeGB
	 3mECi3yNFJ6eVPATh9mOWgWXpYMHLrvjiuuhiTKJbqLv0EzA/8L8qb5A+YWZRaRKx2
	 c3/ULOcI8XsvzVAhhw/QNnHpRbPPN50a90Na4KIKM8RYxn/sX+zRgzMVDu4ScrousS
	 +O8+pvByuoL9GTyG9lg/j6RI93A50hkKUbO3owf7ywIOWObVn7t+I0CJXXn0Z932f1
	 mc2liP6SLK+EQ==
Message-ID: <sashiko-outbox-252261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: qla4xxx: guard fw_ddb_index before freeing DDB on
 session teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261206075110.91357-1-zihengw03@163.com>
References: <20261206075110.91357-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:14:40 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: qla4xxx: teardown fw_ddb_index guard races with flash
  DDB login
--

commit ab9c4aac6f289e71bcf977c1439fd926930ef63a
Author: Ziheng Wei <zihengw03@163.com>

scsi: qla4xxx: guard fw_ddb_index before freeing DDB on session teardown

This patch checks ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES before
calling qla4xxx_clear_ddb_entry(), qla4xxx_free_ddb(), and clear_bit()
in qla4xxx_session_destroy() and qla4xxx_sysfs_ddb_logout_sid().

> diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
> index c9d9fc7c81fb9..c8751ec6c3661 100644
> --- a/drivers/scsi/qla4xxx/ql4_os.c
> +++ b/drivers/scsi/qla4xxx/ql4_os.c

[ ... ]

> @@ -7708,7 +7711,8 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct iscs=
i_cls_session *cls_sess)
>  	} while ((time_after(wtime, jiffies)));
> =20
>  ddb_logout_clr_sess:
> -	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
> +	if (ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES)
> +		qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
>  	/*
>  	 * we have decremented the reference count of the driver
>  	 * when we setup the session to have the driver unload
> @@ -7719,8 +7723,10 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct isc=
si_cls_session *cls_sess)
>  	iscsi_destroy_endpoint(ddb_entry->conn->ep);
> =20
>  	spin_lock_irqsave(&ha->hardware_lock, flags);
> -	qla4xxx_free_ddb(ha, ddb_entry);
> -	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
> +	if (ddb_entry->fw_ddb_index < MAX_DDB_ENTRIES) {
> +		qla4xxx_free_ddb(ha, ddb_entry);
> +		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
> +	}
>  	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> =20
>  	iscsi_session_teardown(ddb_entry->sess);

[Severity: Medium]
Can the new fw_ddb_index checks race with qla4xxx_login_flash_ddb() on
ha->dpc_thread?

qla4xxx_do_dpc() calls qla4xxx_login_flash_ddb() without checking
DF_DISABLE_RELOGIN, and neither teardown path flushes ha->dpc_thread.
qla4xxx_login_flash_ddb() assigns ddb_entry->fw_ddb_index and updates
ha->fw_ddb_index_map[] and ha->tot_ddbs without ha->hardware_lock:

CPU0 (teardown)                   CPU1 (ha->dpc_thread)
qla4xxx_sysfs_ddb_logout_sid()    qla4xxx_do_dpc()
                                    qla4xxx_login_flash_ddb()
                                      qla4xxx_get_ddb_index()
  fw_ddb_index < MAX_DDB_ENTRIES
    (false: INVALID_ENTRY)
                                      ddb_entry->fw_ddb_index =3D idx
  iscsi_destroy_endpoint()
  spin_lock(&ha->hardware_lock)
  fw_ddb_index < MAX_DDB_ENTRIES
    (true: idx)
  qla4xxx_free_ddb()
  clear_bit(idx, ha->ddb_idx_map)
  spin_unlock(&ha->hardware_lock)
                                      ha->fw_ddb_index_map[idx] =3D
                                        ddb_entry
                                      ha->tot_ddbs++
  iscsi_session_teardown()
                                      (drops ref; ddb_entry freed)
                                  qla4xxx_process_ddb_changed()
                                    ddb_entry->ddb_change()
                                      <-- use-after-free

In this interleaving, the split check across iscsi_destroy_endpoint()
skips qla4xxx_clear_ddb_entry() while freeing the index bit before
qla4xxx_login_flash_ddb() finishes, leaking the firmware DDB entry and
corrupting ha->tot_ddbs.

Once device_for_each_child() drops its reference and frees ddb_entry,
ha->fw_ddb_index_map[idx] retains a dangling pointer that
qla4xxx_process_ddb_changed() later calls via ddb_entry->ddb_change().

The same use-after-free occurs if the second check, or the unlocked
guard in qla4xxx_session_destroy(), sees INVALID_ENTRY while
qla4xxx_login_flash_ddb() is still in qla4xxx_get_ddb_index().

Synchronizing teardown with ha->dpc_thread and updating fw_ddb_index,
ha->fw_ddb_index_map[], and ha->tot_ddbs under ha->hardware_lock in
qla4xxx_login_flash_ddb() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206075110.9135=
7-1-zihengw03@163.com?part=3D1
