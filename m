Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811759;
	b=Eh+I+NGJjpGq0WORn+5neuXFabKcONCLj9N1uTy3MLgW+2c1C4DhcAahjevrnvMvrjWW
	 2nGHST1g1ppy3kSry9SPD7n1sPlGkP3tXRpGrbLmA9DtgmY7P4RvrjMZW3hhWJm1UWdZo
	 jZWMkgIEJez+97a20pV6QjntEMBZZPBruT7BL4055TgmS5PCjonvrBCCgkvd5DpgrkBGb
	 Wax6D/qXogYe0tV+ly/MA4N37ioH6lclIldSqN+iM1KlpWwf0RvUYB7DNtqE+upj4AhY9
	 DZ+8Ip0S/6QiFJHZWx0QPBZGBX18kmMZ4Lt3lzmza4Fcff2lomxCzNu7NptWapyfBOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811759;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fhWxJJPrqYy9J3PAWfIkrz0PFBQMog7RTAmrs9KC10k=;
	b=oOOsbhi9dZrN9q+SHBxmeRNrjNECycFTEg76V/TPhUKwq8k0wARU5mftfz1nJad2Noro
	 p9YpBgx/648UMFO8DS6WtT5JYikerRwRpdyREAF4Z8U1eMLg4NlW/GT6Xjh9BKkWXdDQR
	 90MFQr6MT4ZAT0P8BFlApMbrOWC9tSvnhjCM/pH1hbn292lRHAHJc/2Nm3bvPaCMm5gIK
	 HXFeXNjdkWu/IfKQ0WoTqKxYeE7/f/xEAnU4M6ztHsOpKKECDPQWId2YWE5vYqNhOb1au
	 ape9nyDjQ742y31P4razH84d+ybCyE+sUy0O8n68ug/COTqe/YBCwQVD2zU9G9UQlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrZVIUAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE28606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 10:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrZVIUAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEB71F00936;
	Wed,  9 Dec 2026 10:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811758;
	bh=fhWxJJPrqYy9J3PAWfIkrz0PFBQMog7RTAmrs9KC10k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JrZVIUAO/RYhf0IQkeO/4IDvRh8UgLzX+r3UO9jRwTeUUuNexfC6rGRal/p+dHWbY
	 O2qIyAyeyJxVMv6KgNGfSv2vkHyARAGiqrntJp8qYGM2orIhjg2osD10sbwaSGI/y6
	 BcXPv3NjB4F9JK7ay+6/eYMKQ7Jf0MlHJjYNVwV4TWmZiiJ4jd5jgQgp1/9rXpa22i
	 0SLfgWhECX67MCpRD6CCRzuUtUNLuhnqO/eTs7E0+4osWjSmJHeYdQ0oguCs+YPd4K
	 Vi4n6symO6DsakfKkWlKxvm6V3/Zk9IaKZjz0LV199694zYlJlUtxQCl6UVpOlWrFe
	 mO+YqrH8ATFUw==
Message-ID: <sashiko-outbox-258500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: qla4xxx: guard and synchronize fw_ddb_index
 during session teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261209100347.2310096-1-zihengw03@163.com>
References: <20261206075110.91357-1-zihengw03@163.com>
 <20261209100347.2310096-1-zihengw03@163.com>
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
Date: Wed, 09 Dec 2026 10:22:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: qla4xxx: premature qla4xxx_free_ddb() races with logout
  AEN
- [Medium] scsi: qla4xxx: flush_work(&ha->dpc_work) can run before
  INIT_WORK()
- [Medium] scsi: qla4xxx: unconditional flush_work(&ha->dpc_work) stalls
  rx_queue_mutex
--

commit c21c4d5ed2a8de5b0eacbd0bf2b96ed527804d3c
Author: Ziheng Wei <zihengw03@163.com>

scsi: qla4xxx: guard and synchronize fw_ddb_index during session teardown

This commit guards fw_ddb_index against INVALID_ENTRY during session
teardown, synchronizes flash DDB login with teardown via
DF_DISABLE_RELOGIN, ha->hardware_lock, and flush_work(&ha->dpc_work),
and removes a post-teardown clear_bit() write in
qla4xxx_sysfs_ddb_logout_sid().

> diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
> index c9d9fc7c81fb9..5fe63784370ed 100644
> --- a/drivers/scsi/qla4xxx/ql4_os.c
> +++ b/drivers/scsi/qla4xxx/ql4_os.c

[ ... ]

> @@ -3153,6 +3154,15 @@ static void qla4xxx_session_destroy(struct iscsi_c=
ls_session *cls_sess)
>  	DEBUG2(ql4_printk(KERN_INFO, ha, "%s: host: %ld\n", __func__,
>  			  ha->host_no));
> =20
> +	set_bit(DF_DISABLE_RELOGIN, &ddb_entry->flags);
> +	flush_work(&ha->dpc_work);

[Severity: Medium]
Can flush_work(&ha->dpc_work) run before ha->dpc_work is initialized?

qla4xxx_probe_adapter() publishes the host with scsi_add_host() before
calling INIT_WORK(&ha->dpc_work, qla4xxx_do_dpc), and skips INIT_WORK()
entirely if alloc_ordered_workqueue() fails.  Since qla4xxx_session_create()
does not check AF_INIT_DONE or ha->dpc_thread, userspace can create and
destroy a session during probe while ha->dpc_work is still zeroed, hitting
WARN_ON(!work->func) in __flush_work().

qla4xxx_sysfs_ddb_logout_sid() has the same unconditional flush.
Initializing ha->dpc_work before scsi_add_host() would avoid flushing an
uninitialized work_struct.

[Severity: Medium]
Won't flushing ha->dpc_work here stall the global rx_queue_mutex across
unrelated adapter-wide DPC work?

iscsi_if_rx() holds the global rx_queue_mutex while calling
transport->destroy_session() and transport->logout_flashnode_sid().
qla4xxx_do_dpc() runs long blocking operations on the ordered
ha->dpc_thread workqueue (such as qla4xxx_recover_adapter() or
qla4xxx_build_ddb_list()), so waiting on it blocks iSCSI netlink
management across all iSCSI transports for every session torn down.

In qla4xxx_session_destroy(), non-FLASH_DDB sessions never run
qla4xxx_login_flash_ddb(), so gating the flush on
ddb_entry->ddb_type =3D=3D FLASH_DDB would at least avoid the stall during
open-iSCSI session teardown.

[ ... ]

> @@ -7708,7 +7741,16 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct isc=
si_cls_session *cls_sess)
>  	} while ((time_after(wtime, jiffies)));
> =20
>  ddb_logout_clr_sess:
> -	qla4xxx_clear_ddb_entry(ha, ddb_entry->fw_ddb_index);
> +	spin_lock_irqsave(&ha->hardware_lock, flags);
> +	fw_ddb_index =3D ddb_entry->fw_ddb_index;
> +	if (fw_ddb_index < MAX_DDB_ENTRIES) {
> +		qla4xxx_free_ddb(ha, ddb_entry);
> +		ddb_entry->fw_ddb_index =3D INVALID_ENTRY;
> +	}
> +	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> +
> +	if (fw_ddb_index < MAX_DDB_ENTRIES)
> +		qla4xxx_clear_ddb_entry(ha, fw_ddb_index);
>  	/*
>  	 * we have decremented the reference count of the driver
>  	 * when we setup the session to have the driver unload
> @@ -7718,14 +7760,10 @@ static int qla4xxx_sysfs_ddb_logout_sid(struct is=
csi_cls_session *cls_sess)
>  	try_module_get(qla4xxx_iscsi_transport.owner);
>  	iscsi_destroy_endpoint(ddb_entry->conn->ep);
> =20
> -	spin_lock_irqsave(&ha->hardware_lock, flags);
> -	qla4xxx_free_ddb(ha, ddb_entry);
> -	clear_bit(ddb_entry->fw_ddb_index, ha->ddb_idx_map);
> -	spin_unlock_irqrestore(&ha->hardware_lock, flags);
> +	if (fw_ddb_index < MAX_DDB_ENTRIES)
> +		clear_bit(fw_ddb_index, ha->ddb_idx_map);
> =20
>  	iscsi_session_teardown(ddb_entry->sess);

[Severity: Medium]
Can moving qla4xxx_free_ddb() ahead of qla4xxx_clear_ddb_entry() and
clear_bit(fw_ddb_index, ha->ddb_idx_map) clobber a newly allocated
session's DDB index?

qla4xxx_session_logout_ddb() runs after flush_work(&ha->dpc_work) and
causes firmware to queue a DDB_DS_NO_CONNECTION_ACTIVE AEN for
ha->dpc_work.  Once qla4xxx_free_ddb() removes ddb_entry from
ha->fw_ddb_index_map[], qla4xxx_process_ddb_changed() sees a NULL lookup
and clears ha->ddb_idx_map[fw_ddb_index] early:

CPU0 (logout_sid)                      CPU1 (qla4xxx_do_dpc)
qla4xxx_free_ddb()
  fw_ddb_index_map[idx] =3D INVALID
qla4xxx_clear_ddb_entry(ha, idx)
                                       qla4xxx_process_ddb_changed()
                                         lookup(idx) =3D=3D NULL
                                         clear_bit(idx, ddb_idx_map)
                                       qla4xxx_dpc_relogin()
                                         qla4xxx_get_ddb_index() -> idx
                                         fw_ddb_index_map[idx] =3D new_ddb
iscsi_destroy_endpoint()
clear_bit(idx, ddb_idx_map)  <-- clears new session's bit

Once clear_bit() wipes the new session's ownership bit, a subsequent login
can allocate the same fw_ddb_index and corrupt ha->fw_ddb_index_map[] and
the firmware DDB entry.  If the AEN and reallocation happen before
qla4xxx_clear_ddb_entry(), teardown also clears the new session's firmware
slot.

Reordering qla4xxx_free_ddb() ahead of qla4xxx_clear_ddb_entry() and the
conditional clear_bit() in qla4xxx_session_destroy() opens the same
premature AEN-clear window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209100347.2310=
096-1-zihengw03@163.com?part=3D1
