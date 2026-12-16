Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437325;
	b=LLf2E0lwxLlMcVF6mvpz4Dmefbneys+C2Eiv0ZfGAcCQSBJHUeLQPlm12t721u4Hmlfz
	 t7pZ410Z0vUiEVtGrj2kI9VNk3W00nJkTPylIdHuqBShWdf3gb3M9D9UE+uOl1NF0Coro
	 VfahZukMHWzhBC9BUb4gXgkeJFB89U4KKlXoB0klnqg4gnT2I2sHx07KAbRFW6uphWR7s
	 6R+OF4PNHgsIDpQFH7vl23XLEsV0eXOhCxwF87bbcnnj5ygdMzXlnVha+UaBbo2qrTdoF
	 0UV2OnZiVgyGvCLBb9rC+TUglvpWd4eLk3X5oG6tpXrNa3Mh8x9PNGrjvG95shexaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y+c5+ZWrJkqnsy/bAqNeU1x51RdA1xRDG/gbF8dXr/U=;
	b=aeL0L7s5JUkbBTcuwg4RYq7HkgqOGONd7BaEZzcrsotUWVZ6UlmPSFNcOomUPE9fOkHF
	 n9fYEHNONUJ4pOsWQH4kK6Yfmutvyk6Fzjfu+fXd1DnWgrDTSpEJ9uGhFceAyCY5iDbcC
	 zU9DPPnTIPWNedfkJYa/EAlzi8MhjwI+6aZffEmhwLQpH9ADyV+hlnliCnR3N/5TgD99z
	 COq3xj1BoytuftJ6k48hEtVaxgGKgSB4xOshu7F66xOcnOvqznt0+ZxT2twrIVqyjM49l
	 oCKIKlQs9f3rVYvRgSkqCiEM8THIALRiIDGjofZ1eEN0eDPGLUDKJ5RIXxhZzr34XKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="US/GdMOD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDAB606A324;
	Wed, 16 Dec 2026 16:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=US/GdMOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D215B1F00936;
	Wed, 16 Dec 2026 16:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437325;
	bh=y+c5+ZWrJkqnsy/bAqNeU1x51RdA1xRDG/gbF8dXr/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=US/GdMOD0rVVgDonukXSqJXaQoo1v/3K5QNrf62l4aBIjmVia9TOFgx6HppHtZoMo
	 5gYb7rKf6ABDSID/NCvdyUo5gpZSu7to3jKLx9c6U8Gf4zfKe/AYTRp5bzkMHVLZyF
	 tyrarLUaMeZ60AR78Nz+7Bh9cwWfSfrc6Rf/pXMHj/rVIpWRdxp7IqoFkZC7Vox+gg
	 SHA7WWUGYCPbImDdm47OCEd3GsVJCtkESCJgbrN5aXhxJP7jINgSNn4s0/N/+dJ5fb
	 t38l4mAA3YjraMKSxlJsQW8zU9dzhK3U4nWQxcN2VZ4OBDD9ojZda7e5jbj+bPpKVm
	 wD2n0+01fNVnA==
Message-ID: <sashiko-outbox-273419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] scsi: target: xcopy: Honour write protection of the
 destination LUN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261216155009.93582-3-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
 <20261216155009.93582-3-sujaltuladhar1231@gmail.com>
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
Date: Wed, 16 Dec 2026 16:08:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] scsi: target: xcopy check in target_do_xcopy() causes iSCSI
  NULL deref and UAF
- [Critical] scsi: target: direction check in target_do_xcopy() causes
  NULL deref and UAF
- [Medium] scsi: target: target_xcopy_locate_se_dev_e4() breaks on first
  RO mapping
- [Low] scsi: target: unmarked data race on deve->lun_access_ro in xcopy
--

commit 875200148ae2b717c4932c6dd5d253b20efa5740
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: xcopy: Honour write protection of the destination LUN

This commit checks deve->lun_access_ro in target_xcopy_locate_se_dev_e4()
when looking up the destination device for an EXTENDED_COPY command and
rejects non-data-out EXTENDED_COPY commands in target_do_xcopy().

> diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_c=
ore_xcopy.c
> index 62d42944c07b8..f248cda0c9c6b 100644
> --- a/drivers/target/target_core_xcopy.c
> +++ b/drivers/target/target_core_xcopy.c

[ ... ]

> @@ -94,12 +96,16 @@ static int target_xcopy_locate_se_dev_e4(struct se_se=
ssion *sess,
> =20
>  		rc =3D target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
>  		if (rc) {
> -			if (percpu_ref_tryget_live(&this_lun->lun_ref))
> +			if (write && deve->lun_access_ro)
> +				write_protected =3D true;
> +			else if (percpu_ref_tryget_live(&this_lun->lun_ref))
>  				found_dev =3D this_dev;
>  			break;
>  		}
>  	}
>  	rcu_read_unlock();
> +	if (write_protected)
> +		return -EROFS;
>  	if (found_dev =3D=3D NULL)
>  		goto err_out;

[Severity: Medium]
Can this break early and reject a valid copy when the same se_device is
mapped to the initiator both read-only and read-write?

core_enable_device_list_for_node() keys nacl->lun_entry_hlist by
mapped_lun and prepends entries with hlist_add_head_rcu(), so a read-only
mapping added after a read-write mapping is visited first.  Unconditionally
breaking on the first match then returns -EROFS without checking later
read-write entries (or live entries if an earlier mapping is tearing down).

Also, checking write_protected before found_dev would return -EROFS and
leak lun_ref if the loop continues past a read-only entry.  Consider
breaking only once percpu_ref_tryget_live() succeeds (recording the matched
se_lun) and returning -EROFS only when found_dev is NULL and
write_protected is set.

[Severity: Low]
Is there an unmarked data race on deve->lun_access_ro here?

target_xcopy_locate_se_dev_e4() reads deve->lun_access_ro under
rcu_read_lock() without nacl->lun_entry_mutex, while
core_update_device_list_access() and core_disable_device_list_for_node()
update it in place with plain stores.  Under CONFIG_KCSAN, a concurrent
configfs write_protect change or LUN unmap will report a data race;
pairing READ_ONCE() here with WRITE_ONCE() on the writers would avoid it.

[ ... ]

> @@ -897,6 +907,12 @@ sense_reason_t target_do_xcopy(struct se_cmd *se_cmd)
>  				se_cmd->data_length, XCOPY_HDR_LEN);
>  		return TCM_PARAMETER_LIST_LENGTH_ERROR;
>  	}
> +	/*
> +	 * Without a data-out buffer the write protection check in
> +	 * transport_lookup_cmd_lun() did not apply to this command.
> +	 */
> +	if (se_cmd->data_direction !=3D DMA_TO_DEVICE)
> +		return TCM_INVALID_FIELD_IN_COMMAND_IU;

[Severity: Critical]
Can checking data_direction in target_do_xcopy() cause a NULL pointer
dereference when an iSCSI initiator sends EXTENDED_COPY with
ISCSI_FLAG_CMD_READ and ImmediateData?

Because spc_parse_cdb() does not reject the direction, iscsit_setup_scsi_cm=
d()
leaves cmd->sense_reason as 0 with cmd->immediate_data set.
iscsit_process_scsi_cmd() then calls transport_generic_new_cmd(), which sees
cmd->data_direction !=3D DMA_TO_DEVICE, runs target_execute_cmd() synchrono=
usly,
and still returns 0.

That first execution fails in target_do_xcopy() and runs
transport_generic_request_failure() -> transport_lun_remove_cmd(), which
sets cmd->se_lun to NULL.  Because transport_generic_new_cmd() returned 0,
iscsit_handle_scsi_cmd() still receives the immediate data and calls
iscsit_execute_cmd() -> target_execute_cmd() a second time, where
target_alua_state_check() dereferences cmd->se_lun.

Checking data_direction in spc_parse_cdb() instead sets cmd->sense_reason
before iscsit_process_scsi_cmd(), so the immediate payload is dumped cleanly
without calling transport_generic_new_cmd().

[Severity: Critical]
Can that same double target_execute_cmd() path cause a double
target_put_sess_cmd() and use-after-free when ALUA checking is bypassed?

On backstores with TRANSPORT_FLAG_PASSTHROUGH_ALUA or when a Unit Attention
is pending, the second __target_execute_cmd() skips target_alua_state_check=
()
and runs transport_generic_request_failure() a second time.  That drops
cmd->se_cmd.cmd_kref from 1 to 0 via target_put_sess_cmd() and frees
t_data_sg and cmd in iscsit_release_cmd() while cmd is still linked on
conn->conn_cmd_list and queued for a response.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155009.9358=
2-1-sujaltuladhar1231@gmail.com?part=3D3
