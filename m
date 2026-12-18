Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596385;
	b=GdpQ95LEP4EZ+8KdQ6rWi8eSp7P5qkj5JwxzkYQ4d/CxOKtPyf/FY5Vs02ps2h/+wwIy
	 1MWS2cVJ84kj5was5sBpB7aQrgPyU5B+97JTTkuhXQict1xd7chkvcaoKby/z251LIb6U
	 6u2PzFlQpvgOTveGxnjlgIbWzqg/vxgbtz+fdxcM/8iV7IdqSaATVbwCwad25pBtmcwC2
	 WxjbWN0+6o2FhJJgJxE0kwU9jVzDBc+V9YublzItOZd0VPyIcq7pTGoVxiytstOr9Q6ZK
	 vK6BzJcX7JikSgyUe4dlZk+YE2qd/QACJ8KXBVTySqrxewGN797AM3lEWb/3oRh1Syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v4+rnVs4t6akO/32dfvOcImeVshrAAAiM7JmySb3Cxg=;
	b=nplMxexV7LZVCCCx5YDfVorF9s/YkaMGjLSVcsLI1GjYAjihQ0pOARyTNp4UgVogB9Fg
	 VaQFR9dqlxzz4idpOm+p1P2INWYe8c99SljsgrMCcg2S/n91uGaiw+ZmpliQmbcWA5y6D
	 9niO+vTAJX26PE70/FdH3oeplw9Bs1awFwWZDJHBqHTx+KXOvMEW8H5ET4Cr1syjApYBa
	 XfHsyhs/i8c/0bm7hwk5MQaMneWPKFvzbOPBhLEI7sY+neffSZTMuelljjqdRr162AYe3
	 3rAyV3attViAHdFXzhH8cU79MDvgkYSAo/1NGc4XWxoxgUyxCHfyk6hDDjLeoB5qfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d82hQGJr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914EF606A685;
	Fri, 18 Dec 2026 12:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d82hQGJr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467AF1F000DA;
	Fri, 18 Dec 2026 12:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596385;
	bh=v4+rnVs4t6akO/32dfvOcImeVshrAAAiM7JmySb3Cxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d82hQGJrrprLusnhs82vl710ur4M6XskdbDpQKiOPsQUybkx8l8ZxlaAZfTzlV65X
	 2yfO+UqsHeyOsdXWR7e5T34X2xd4Q3mHzgKZmtTiebSo2pvAqj++EnAzuCfk95NuSs
	 V3BTtnjZZyr6W9EXuxk4kypQQkDFg/kdFcK8M9ppMFvK9zSYKl6H3q1Qp+IFaeHPcD
	 vuMPSLiXkxM6ll+YOn/uDR2Gmmy6BNDObxkMdKJG1StjuJxmE6CbQdWcw589e96mbE
	 jztl+ZF+DiAIPvxqA/upWT0aww+w3mMGDJlZmQIysXQncbsnLA8kZR4qN9vHOU+j3c
	 85lu3Cux6Buew==
Message-ID: <sashiko-outbox-277583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: target: core: Reject a data buffer with no data
 direction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261218120354.45167-1-sujaltuladhar1231@gmail.com>
References: <20261218120354.45167-1-sujaltuladhar1231@gmail.com>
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
Date: Fri, 18 Dec 2026 12:19:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: target: target_cmd_parse_cdb() rejects UASP
  SYNCHRONIZE_CACHE and VERIFY
--

commit 924bf8d818e169959b76f81ff4a390d946eac701
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: core: Reject a data buffer with no data direction

This commit rejects commands in target_cmd_parse_cdb() that have a non-zero
data_length when data_direction is neither DMA_TO_DEVICE nor DMA_FROM_DEVIC=
E,
returning TCM_INVALID_FIELD_IN_COMMAND_IU.

> diff --git a/drivers/target/target_core_transport.c b/drivers/target/targ=
et_core_transport.c
> index 6414e786a3979..c2af38bb1cd0d 100644
> --- a/drivers/target/target_core_transport.c
> +++ b/drivers/target/target_core_transport.c
> @@ -1606,6 +1606,15 @@ target_cmd_parse_cdb(struct se_cmd *cmd)
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * A buffer must be data-in or data-out. The fileio and ramdisk
> +	 * backends write it for any other direction, and the write protection
> +	 * check in transport_lookup_cmd_lun() only looks at DMA_TO_DEVICE.
> +	 */
> +	if (cmd->data_length && cmd->data_direction !=3D DMA_TO_DEVICE &&
> +	    cmd->data_direction !=3D DMA_FROM_DEVICE)
> +		return TCM_INVALID_FIELD_IN_COMMAND_IU;

[Severity: High]
Does this reject valid SYNCHRONIZE_CACHE and VERIFY commands from USB gadget
UASP (f_tcm)?

In drivers/usb/gadget/function/f_tcm.c, usbg_submit_cmd() submits commands
with TARGET_SCF_UNKNOWN_SIZE (setting cmd->unknown_data_length), and
get_cmd_dir() returns DMA_NONE for SYNCHRONIZE_CACHE and VERIFY.

In sbc_parse_cdb(), SYNCHRONIZE_CACHE (when ops->execute_sync_cache is set)
and VERIFY jump to check_lba inside the SCF_SCSI_DATA_CDB block:

drivers/target/target_core_sbc.c:sbc_parse_cdb() {
    ...
	if (cmd->se_cmd_flags & SCF_SCSI_DATA_CDB) {
		...
check_lba:
		...
		if (!(cmd->se_cmd_flags & SCF_COMPARE_AND_WRITE))
			size =3D sbc_get_size(cmd, sectors);
	}

	return target_cmd_size_check(cmd, size);
}

With a non-zero sector count, sbc_get_size() sets a non-zero size and
target_cmd_size_check() copies it into cmd->data_length while
cmd->data_direction remains DMA_NONE.  The new check then fails those
commands with TCM_INVALID_FIELD_IN_COMMAND_IU instead of completing them.

Guarding the sbc_get_size() call with (cmd->se_cmd_flags & SCF_SCSI_DATA_CD=
B)
in sbc_parse_cdb() would keep size at 0 for these non-data commands.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218120354.4516=
7-1-sujaltuladhar1231@gmail.com?part=3D1
