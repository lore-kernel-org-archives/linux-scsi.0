Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074841;
	b=xR4fp3tJI8Qi8i44XQeEu09sImaaNxwE2Jg92j1Wnpg0tJz8FL4kzrn9od24rfufPzsf
	 YzdG0AqSxwkZFg6QJN3Yd7TOlXk6eMbfNPvfTVKpDEvYt7l6Nf6YXLfzNo6JHkeKmThUl
	 eOvtSUFGADbCkXBMxRmcAMukbtSADbi2JgxHIjFmXEav+qcW50zuT1RBI8p5/0p7V5FAF
	 vc8m0dyJ8JqvLNJa9hcafFvShvukdXUzKDcbsXEFAIC+BcLhJXWOkQgGGg6yptp1EDRvw
	 64Y/20xs5hrIdFLH80I0Z0hYC5qEX79SXXIszLMrAju0eSxfZH0g0NaePDvgR+492/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J8VI3/qVPXFtXHAP+2Ll9aMUb3RekiNctVSwouUuQf0=;
	b=WKGaKbiI0/fznDq5Bty5R/DtPRrxXbl1gqkOR3A/qjIdtl7OKuaMKvsv1IJB5NUZh8Ww
	 Xpuqj3rfjRX1dC5nOyAZYh1xGwuu+9PHR1VCsHoF3szgv1OreJLc+uSCP3tVEVhCV0ZYT
	 /+iv+VZ/LUTciX8sd2UVKlpS1jjhZ/IwSoIEarYL8b43OkZKc6XPBdGjpII/s9MBCFZ/U
	 m15WFJ2CPewxm1LVYHi9ghGnYn1fm+r3StQNrO+HwppcFKR/Gex3tDcyudbyxRbnNDaIN
	 qKI7XhMZ/Mz8m/zZZA6DmwbzVXk1T3Q3w3VfKv8WfwSXSl4mkV8cHhnecLy0Zo42Zgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBcaQ19v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473A7606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBcaQ19v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F561F01562;
	Sat, 12 Dec 2026 11:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797074840;
	bh=J8VI3/qVPXFtXHAP+2Ll9aMUb3RekiNctVSwouUuQf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IBcaQ19vOIv8GC+g3wS7eSHxrPafVgocBAvZmOYupJGRX+w2fZZeDz+EAn5YXYBBG
	 YkvW9LE1X9aOhfweam6gkgQaTo7lulxNZbaM0iWMnyAv+kr5+5J1WbmUp6CDphWKOM
	 7wrR7AWKNMoDBxkEsc1b0q54xwtTWcn39NMowDHMeWn/0Ozf/4fPxeb+t76pLODvXK
	 KcVWK8UODduZMgEKaUq8QFMpilfGpK8Zf2hqT/g5QE9QCr+7lvbbB0qJDDvNy4LSO1
	 9CT0c2BRgBZqA3GnQZbYW2uBq+wWfKzNTm1W8TGb6aXwI/eqcHmvwuSquUqq8KP57/
	 13tR+e6M+Uirg==
Message-ID: <sashiko-outbox-265477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] scsi: qla4xxx: guard and synchronize fw_ddb_index
 during session teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261212110548.83291-1-zihengw03@163.com>
References: <20261212110548.83291-1-zihengw03@163.com>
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
Date: Sat, 12 Dec 2026 11:27:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] scsi: qla4xxx: permanent ddb_idx_map leak in
  qla4xxx_get_ddb_index()
- [Medium] scsi: qla4xxx: uninitialized login_mutex race in
  qla4xxx_sess_conn_setup()
- [Medium] scsi: qla4xxx: login_mutex held across teardown stalls
  ha->dpc_thread
- [Medium] scsi: qla4xxx: fw_ddb_index set to 0xFFFF before
  iscsi_session_teardown()
--

commit 412c7d04bf493ad732e081fb8d1d7dfe90b87b0d
Author: Ziheng Wei <zihengw03@163.com>

scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown

This patch adds a per-DDB login_mutex and torn_down flag to serialize
flash DDB login, AEN handling, and session teardown, guards firmware
mailbox calls and bitmap updates against INVALID_ENTRY, and removes
asynchronous ddb_idx_map bit clearing from the AEN handlers.

> diff --git a/drivers/scsi/qla4xxx/ql4_init.c b/drivers/scsi/qla4xxx/ql4_i=
nit.c
> index 301bc09c83650..7f896c738a776 100644
> --- a/drivers/scsi/qla4xxx/ql4_init.c
> +++ b/drivers/scsi/qla4xxx/ql4_init.c

[ ... ]

> @@ -1169,25 +1168,35 @@ int qla4xxx_process_ddb_changed(struct scsi_qla_h=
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
> +		spin_unlock_irqrestore(&ha->hardware_lock, flags);
> +
>  		ql4_printk(KERN_ERR, ha, "%s: No ddb_entry at FW index [%d]\n",
>  			   __func__, fw_ddb_index);
> -
> -		if (state =3D=3D DDB_DS_NO_CONNECTION_ACTIVE)
> -			clear_bit(fw_ddb_index, ha->ddb_idx_map);
> -
>  		goto exit_ddb_event;
>  	}
> +	cls_sess =3D ddb_entry->sess;
> +	get_device(&cls_sess->dev);
> +	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> =20
> -	ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
> +	mutex_lock(&ddb_entry->login_mutex);
> +	if (!ddb_entry->torn_down &&
> +	    ddb_entry->fw_ddb_index =3D=3D fw_ddb_index &&
> +	    !test_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags))
> +		ddb_entry->ddb_change(ha, fw_ddb_index, ddb_entry, state);
> +	mutex_unlock(&ddb_entry->login_mutex);
> +	put_device(&cls_sess->dev);

[Severity: Medium]
Can blocking on ddb_entry->login_mutex here stall the single-threaded
adapter-wide ha->dpc_thread during session teardown?

All three teardown paths hold login_mutex across qla4xxx_session_logout_ddb=
(),
the 10s LOGOUT_TOV polling loop, qla4xxx_clear_ddb_entry(), and
iscsi_session_teardown().  The logout mailbox command triggers an AEN for
fw_ddb_index while ha->fw_ddb_index_map[fw_ddb_index] still points to
ddb_entry, so qla4xxx_process_ddb_changed() blocks ha->dpc_thread for the
entire teardown only to see torn_down set and return.

While ha->dpc_thread is stalled, AENs, link recovery, and relogin for all
other sessions on the adapter cannot run, and DPC_RESET_HA or ISP8xxx IDC
recovery cannot execute if a mailbox command times out or SCSI EH runs
during teardown.  In __qla4xxx_sysfs_ddb_logout_sid(), holding login_mutex
also blocks DDB_DS_SESSION_FAILED AENs from arming the relogin timer,
turning the 18s RELOGIN_TOV loop into a full uninterruptible stall under
rx_queue_mutex.

> diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
> index c9d9fc7c81fb9..c2e3675b996d8 100644
> --- a/drivers/scsi/qla4xxx/ql4_os.c
> +++ b/drivers/scsi/qla4xxx/ql4_os.c

[ ... ]

> @@ -2971,8 +2977,10 @@ int qla4xxx_get_ddb_index(struct scsi_qla_host *ha=
, uint16_t *ddb_index)
>  				   tmp_ddb_index);
>  			goto get_ddb_index;
>  		}
> +		clear_bit(tmp_ddb_index, ha->ddb_idx_map);
>  		DEBUG2(ql4_printk(KERN_INFO, ha,
>  				  "Free FW DDB not available\n"));
> +		goto exit_get_ddb_index;
>  	}

[Severity: High]
Does removing clear_bit(fw_ddb_index, ha->ddb_idx_map) from
qla4xxx_process_ddb_changed() permanently leak ha->ddb_idx_map bits when
qla4xxx_req_ddb_entry() fails with MBOX_STS_COMMAND_ERROR?

When firmware transiently holds a slot and returns MBOX_STS_COMMAND_ERROR,
qla4xxx_get_ddb_index() jumps back to get_ddb_index leaving tmp_ddb_index
set in ha->ddb_idx_map with no owning ddb_entry.  Previously, the
NULL-lookup DDB_DS_NO_CONNECTION_ACTIVE AEN path reclaimed that bit; with
it removed, repeated retries progressively exhaust MAX_DDB_ENTRIES until
all new session creations and flashnode logins fail.

Advancing a scan cursor with find_next_zero_bit() and clearing
tmp_ddb_index on MBOX_STS_COMMAND_ERROR before retrying would avoid both
infinite retries and permanent leaks.

[ ... ]

> @@ -3178,14 +3210,21 @@ static void qla4xxx_session_destroy(struct iscsi_=
cls_session *cls_sess)
>  	} while ((time_after(wtime, jiffies)));
> =20
>  destroy_session:
> -	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
> -	if (test_and_clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags))
> -		clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
> +	if (fw_ddb_index < MAX_DDB_ENTRIES)
> +		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
> +
>  	spin_lock_irqsave(&ha->hardware_lock, flags);
> -	qla4xxx_free_ddb(ha, ddb_entry);
> +	if (fw_ddb_index < MAX_DDB_ENTRIES) {
> +		qla4xxx_free_ddb(ha, ddb_entry);
> +		clear_bit(fw_ddb_index, ha->ddb_idx_map);
> +		clear_bit(DDB_CONN_CLOSE_FAILURE, &ddb_entry->flags);
> +		ddb_entry->fw_ddb_index =3D INVALID_ENTRY;
> +	}
>  	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> =20
>  	iscsi_session_teardown(cls_sess);
> +	mutex_unlock(&ddb_entry->login_mutex);
> +	put_device(&cls_sess->dev);

[Severity: Medium]
Can setting ddb_entry->fw_ddb_index to INVALID_ENTRY before
iscsi_session_teardown() cause concurrent SCSI I/O to submit IOCBs with
target ID 0xFFFF?

Because teardown holds login_mutex and sets torn_down before logout, the
logout AEN skips ddb_entry->ddb_change() and never blocks the session.
cls_sess->state remains ISCSI_SESSION_LOGGED_IN until
iscsi_session_teardown() transitions it to ISCSI_SESSION_FREE:

CPU0                                 CPU1
qla4xxx_session_destroy()
  ddb_entry->fw_ddb_index =3D 0xFFFF
                                     qla4xxx_queuecommand()
                                       iscsi_session_chkready() /* OK */
                                       qla4xxx_send_command_to_isp()
                                         cmd_entry->target =3D 0xFFFF
                                         <-- invalid target ID to FW
  iscsi_session_teardown(cls_sess)
    session->state =3D ISCSI_SESSION_FREE

The same ordering occurs in __qla4xxx_sysfs_ddb_logout_sid() and
qla4xxx_destroy_fw_ddb_sess(), and SCSI EH paths such as
qla4xxx_send_marker_iocb() likewise write ddb_entry->fw_ddb_index into
hardware IOCBs without checking against MAX_DDB_ENTRIES.

[ ... ]

> @@ -6934,6 +6973,7 @@ static int qla4xxx_sess_conn_setup(struct scsi_qla_=
host *ha,
>  	module_put(qla4xxx_iscsi_transport.owner);
>  	sess =3D cls_sess->dd_data;
>  	ddb_entry =3D sess->dd_data;
> +	mutex_init(&ddb_entry->login_mutex);
>  	ddb_entry->sess =3D cls_sess;
> =20
>  	cls_sess->recovery_tmo =3D ql4xsess_recovery_tmo;

[Severity: Medium]
Can concurrent session teardown lock ddb_entry->login_mutex before
mutex_init() has run here?

iscsi_session_setup() publishes cls_sess to sesslist, shost_gendev
children, and userspace before mutex_init(&ddb_entry->login_mutex) and
qla4xxx_setup_flash_ddb_entry() execute (qla4xxx_session_create() has the
same post-publish mutex_init()):

CPU0                                 CPU1
qla4xxx_sess_conn_setup()
  iscsi_session_setup()
    iscsi_add_session() /* published */
                                     qla4xxx_sysfs_ddb_logout_sid()
                                       mutex_lock(&ddb_entry->login_mutex)
                                       <-- uninitialized all-zero mutex
  mutex_init(&ddb_entry->login_mutex)
  qla4xxx_setup_flash_ddb_entry()

A concurrent netlink teardown or adapter removal via
qla4xxx_destroy_fw_ddb_sess() can lock an uninitialized all-zero mutex,
dereference a NULL ddb_entry->ha, or observe fw_ddb_index =3D=3D 0 instead =
of
INVALID_ENTRY and tear down unrelated firmware DDB slot 0.  After
qla4xxx_setup_flash_ddb_entry(), qla4xxx_sess_conn_setup() also continues
initializing the connection and endpoint without holding login_mutex or a
device reference on cls_sess, allowing concurrent teardown to free
cls_sess mid-setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212110548.8329=
1-1-zihengw03@163.com?part=3D1
