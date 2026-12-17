Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472603;
	b=lp0RgEle2x3aV/LmgccDKY+D6KlKHXTqilF4SqwnyZ5glkmP+whmeIlEbEGaEXeK7A6V
	 TOy8MHxYzeodxRO+D2vMIMf1lvtv37IyDJKwnOJ84au4ef5ZJ5W0T8XWs2v+l/rN73Z4H
	 EkEPTctWUFHXz32MhOTbwtxYorVVBSyoIwDOjrTN/Rsy0S7KiZspIudug3t5xgSIh8sDF
	 yhnbvNS66mnX9pWkNWVw6Vx+6qnlMU0ALnJgeGasUsy6s0ZS/6sRLzgA/UuEnexamnLMd
	 Ue+IU3cnY2tssz94agFWX0DUePgvi2ss5Rd/7m62f7ZC653GEb7gKy/h+enOGoXj2HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d9uUle/ouInAsfNW26pSKNnbL5AevOnRGL+RAgj4dbk=;
	b=1X12t8qohJWkrW7q2ZqjUP8hFLL8eM9Hmc6CtG/DO9/GMnie+O/4VjGXRWMIOTPcAZY7
	 pyeNSMjGWsVWXR1AX028BYA5rEQzBSPzI85Vh9PwqA6ROgipChlMcjdY9wlO1BE824B8u
	 y66USef1CE0gX8QUFwixW/8LgqaavvIew40IL8d8F1kXG+SfFeyWzY+kHjnugw7w5FCw6
	 OPb8LEDDcLphoIJ2ju8x2MDGXbSygy6UCB0ydGLr3A7kBhF83FTBzEZZodw9sIibvOUAA
	 HZhDW8/3M8Md7I486/AnL0FMHYB5UgcJj8cOTMwV+wIbaudGTQUBSoMYO3r16U5HPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+3Xxm+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E9606A31D;
	Thu, 17 Dec 2026 01:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+3Xxm+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13BF1F01564;
	Thu, 17 Dec 2026 01:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472603;
	bh=d9uUle/ouInAsfNW26pSKNnbL5AevOnRGL+RAgj4dbk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k+3Xxm+A0Dx1agLCINms8OrAQr1OGCcI9OIcvJtRVHELuVZqhU0ggI5Sc1e6+UBCa
	 5txBP683L51NT5Tdrg1SgEz1bBIVlYzwLJd6uWYW3DRw0l6UkS5+awBjMhYvdiZCZg
	 vveh8Yh71udMiBvkcoZ9CVSxELWZ5MTQWAMInzuNdbG7wF8HUfQP5JMKqeZtmN0R5I
	 z0K07qB10kwT67WDGG8QeEeshpsVDpXMr0kH/7ELEn4ez58GA3TyXt2daw07bXx5nO
	 N9cGZlu6Gzv7FNM95wpmZEiIoEDHEmA8oOwG9zhgAyBg33PwQo4Gxbs05CysGHEGb4
	 dNTHw70iVYPKw==
Message-ID: <sashiko-outbox-274337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] scsi: target: xcopy: Honour write protection of
 the destination LUN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261217013904.30066-3-sujaltuladhar1231@gmail.com>
References: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
 <20261217013904.30066-3-sujaltuladhar1231@gmail.com>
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
Date: Thu, 17 Dec 2026 01:56:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: target: spc_parse_cdb() skips XCOPY direction check when
  CDB size is 0
- [Low] scsi: target: xcopy: unconditional break on dying LUN aborts
  multi-LUN scan
- [Low] scsi: target: unmarked data race on deve->lun_access_ro in xcopy
--

commit f91e727f29a6229ca48dccee68af07cba8d5fc66
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: xcopy: Honour write protection of the destination LUN

This commit rejects EXTENDED COPY commands when the initiator only has
read-only mappings for the destination device, and rejects EXTENDED COPY
commands with a non-empty parameter list that do not use a data-out buffer.

> diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_cor=
e_spc.c
> index 904e9a6b0a1ee..0b91e8c44f1dc 100644
> --- a/drivers/target/target_core_spc.c
> +++ b/drivers/target/target_core_spc.c
> @@ -2513,6 +2513,13 @@ spc_parse_cdb(struct se_cmd *cmd, unsigned int *si=
ze)
>  		break;
>  	case EXTENDED_COPY:
>  		*size =3D get_unaligned_be32(&cdb[10]);
> +		/*
> +		 * The parameter list must come in a data-out buffer, otherwise
> +		 * the write protection check in transport_lookup_cmd_lun() did
> +		 * not apply to the command.
> +		 */
> +		if (*size && cmd->data_direction !=3D DMA_TO_DEVICE)
> +			return TCM_INVALID_FIELD_IN_COMMAND_IU;

[Severity: High]
Can a zero CDB parameter list length still bypass the direction check when
cmd->data_length is non-zero?

Over xen-scsiback, a guest can send an EXTENDED_COPY CDB with cdb[10..13]
set to zero (*size =3D=3D 0), sc_data_direction set to DMA_NONE or
DMA_BIDIRECTIONAL, and a non-zero SGL containing a valid XCOPY parameter
list.

transport_lookup_cmd_lun() only enforces deve->lun_access_ro for
DMA_TO_DEVICE, spc_parse_cdb() skips the new check because *size is zero,
and target_cmd_size_check() only truncates cmd->data_length on underflow
for DMA_FROM_DEVICE.  transport_generic_new_cmd() then invokes
target_do_xcopy() immediately, which checks se_cmd->data_length rather
than *size and writes onto the read-only receiving LUN.

Checking (*size || cmd->data_length) && cmd->data_direction !=3D DMA_TO_DEV=
ICE
would close this bypass.

> diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_c=
ore_xcopy.c
> index f5024672114da..dc18d17593a5b 100644
> --- a/drivers/target/target_core_xcopy.c
> +++ b/drivers/target/target_core_xcopy.c

[ ... ]

> @@ -94,14 +96,22 @@ static int target_xcopy_locate_se_dev_e4(struct se_se=
ssion *sess,
> =20
>  		rc =3D target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
>  		if (rc) {
> +			/* It may also be mapped read-write through another LUN. */
> +			if (write && deve->lun_access_ro) {
> +				write_protected =3D true;
> +				continue;
> +			}

[Severity: Low]
Can this plain load of deve->lun_access_ro race with concurrent updates or
MappedLUN teardown?

target_xcopy_locate_se_dev_e4() reads deve->lun_access_ro under
rcu_read_lock() without holding nacl->lun_entry_mutex, while
core_update_device_list_access() updates it in place with a plain store,
causing a KCSAN data race.

In addition, core_dev_del_initiator_node_lun_acl() unmaps a MappedLUN
without killing the underlying TPG se_lun->lun_ref, and
core_disable_device_list_for_node() clears orig->lun_access_ro before
calling call_rcu():

CPU0                                   CPU1
core_dev_del_initiator_node_lun_acl()
  core_disable_device_list_for_node()
    hlist_del_rcu(&orig->link)
    orig->lun_access_ro =3D false
                                       target_xcopy_locate_se_dev_e4()
                                         rcu_read_lock()
                                         if (write && deve->lun_access_ro)
                                           <-- reads false, skips check
                                         percpu_ref_tryget_live(...)
    call_rcu(&orig->rcu_head, ...)

During the RCU grace period, target_xcopy_locate_se_dev_e4() can read
lun_access_ro as false, acquire this_lun->lun_ref, and write to the
unmapped read-only LUN.

Pairing WRITE_ONCE() and READ_ONCE() on lun_access_ro and not clearing
orig->lun_access_ro before the RCU grace period ends would avoid both
issues.

>  			if (percpu_ref_tryget_live(&this_lun->lun_ref))
>  				found_dev =3D this_dev;
>  			break;
>  		}
>  	}
>  	rcu_read_unlock();
> -	if (found_dev =3D=3D NULL)
> +	if (!found_dev) {
> +		if (write_protected)
> +			return -EROFS;
>  		goto err_out;
> +	}

[Severity: Low]
Should the break stay inside the percpu_ref_tryget_live() check so a dying
LUN does not cut short the scan for a live read-write LUN?

core_tpg_remove_lun() unlinks deve via hlist_del_rcu() and immediately
calls transport_clear_lun_ref() -> percpu_ref_kill(&lun->lun_ref) before
an RCU grace period elapses.  A concurrent target_xcopy_locate_se_dev_e4()
can therefore hit a dying LUN where percpu_ref_tryget_live() returns false.

Because the break is unconditional, the loop exits with found_dev NULL
instead of checking later entries in nacl->lun_entry_hlist.  If an earlier
read-only LUN set write_protected, this spuriously returns -EROFS
(TCM_WRITE_PROTECTED) even when a live read-write mapping exists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217013904.3006=
6-1-sujaltuladhar1231@gmail.com?part=3D3
