Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883443;
	b=Bt6xLn0ucUlSM6BN8G+0XbvPbWEzsWDnCb5SUyOKVCejrvaGdF2uTDCdyps3XgG/F1q5
	 aFTCWCy8dL8dVUow6eBIgJMaPUdhjQHtDhCrOe1OPaeDM7XrFFamehNr76+okc2fA7qoc
	 AJ5yDOwhR66D6cn6NyGR2+hPPXzuWYLFHjHB6xTqY8qHozh2WO3aAlr3ITRU0XS24D8J0
	 kLpl5MajqMj/+K7Xue7YU8xLPTbwm3dTr4EC7Jws7qMRadudapvbrjO8JOyaWOr8oVpO+
	 BwLe9vz7sigLGGdmKYDzBLM4QpxKg78lppzIK19ohapR1ALL7t+so4fW8YTtqLtNR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9r/YJCQmtqqA9Bhxu/4I8Ys4t5g8uOqbSJdUTNokpNQ=;
	b=NUlIj1QSqFRdCEkoI2mp0kIsxcOO+yefXQP7L2+plMqmeGrjeA8BJ3WLbveqfhtiLZIY
	 CEZxC13LxEYPKeOMD0nLNnCUG3EjF5XkmrBxhrwd6eUsxf13CRB7GFErdUv6afxWiLd1H
	 QXuR5bUv32acJoGm11Lmvr7szYSGjoHdVCmbPJMVpCsbka8eohkv+9okhz0X0aXA8ePJ3
	 bDFYyfa13WFFI+3pSKxOP+hDvzxVagU2DrmKyw9sr3Ew39x5s3pMkq8uIwTUDt2UiclW+
	 Ua6LAqdCQtwZLYejv8Dsu1PFHLE+S+Ymy6pCZLzLv/a1FIhnlsPkWO4xa6uqtjI830A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFq1NDkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF85606A337
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 20:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFq1NDkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A8F1F000D9;
	Mon, 21 Dec 2026 20:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883443;
	bh=9r/YJCQmtqqA9Bhxu/4I8Ys4t5g8uOqbSJdUTNokpNQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nFq1NDktIhLMw7SzS6v/xWWA3xoectJob9RECVlKapfBvL+tg3q/aPqiNLUESb7ry
	 ydZKFlFv+H6VtRcpcDkEr6YNlls1wyYHuqSx7VEiV3unIZ4eqDnB2RgsRe4ERqMYRa
	 DoUgf3qf46CJHAWWJYXMhWLxbMqr17m2mCP8qaRPJpIDATdlEHYMRYR9zNrZf9UBga
	 CzFk3WCPHt+iwaT7YkSWtfz7zHQd7wuPdYtAyOKEyZR4d5uft7JLY4TW6RePkUWeWg
	 98wVunh0ejgta4+aJdMsMAwlR/vxrnyD3dzk8Xl2LU4UDcwDVwYKTcR9Gs76TW3Qbp
	 nCACbFzxg0NWg==
Message-ID: <sashiko-outbox-283143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/12] scsi: megaraid_sas: validate host_device_list
 count before use as loop bound
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222013500.1464892-13-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
 <20261222013500.1464892-13-sweeti.vandure@broadcom.com>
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
Date: Mon, 21 Dec 2026 20:04:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] megaraid_sas: unlocked DMA and count TOCTOU in
  megasas_add_remove_devices()
--

commit f10a2ceef38d4f7747f3ef8f1dea9d2da9fa8fe6
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: validate host_device_list count before use as loop bound

This commit byte-swaps targetid_list->count in megasas_add_remove_devices()
and skips the rescan if the count exceeds the host_device_list buffer
capacity.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 86402296ec400..a57b485e04fd3 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -8913,7 +8914,23 @@ void megasas_add_remove_devices(struct megasas_ins=
tance *instance,
> =20
>  	if (instance->enable_fw_dev_list) {
>  		targetid_list =3D instance->host_device_list_buf;
> -		for (i =3D 0; i < targetid_list->count; i++) {
> +
> +		/*
> +		 * count is a firmware-written __le32 field in a DMA-coherent
> +		 * buffer. Used raw as a loop bound it is never byte-swapped
> +		 * and never checked against the buffer's actual capacity, so
> +		 * a firmware-supplied out-of-range value drives the loop
> +		 * below to read past host_device_list[].
> +		 */
> +		count =3D le32_to_cpu(targetid_list->count);
> +		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
> +			dev_warn(&instance->pdev->dev,
> +				 "Invalid host_device_list count %u; skipping rescan\n",
> +				 count);
> +			return;
> +		}
> +
> +		for (i =3D 0; i < count; i++) {
>  			targetid_entry =3D &targetid_list->host_device_list[i];

[Severity: Medium]
Can caching count across this sleeping loop trigger a CONFIG_UBSAN_BOUNDS
violation on targetid_list->host_device_list[i]?

megasas_aen_polling() drops instance->reset_mutex before calling
megasas_add_remove_devices() while instance->aen_cmd is NULL.  A concurrent
MEGASAS_IOC_GET_AEN ioctl in megasas_mgmt_ioctl_aen() can register a new AEN
command and schedule a second megasas_aen_polling() worker that overwrites
the shared host_device_list_buf while the first worker sleeps in
scsi_add_device():

Worker 1                            Worker 2
megasas_aen_polling()
  mutex_unlock(&reset_mutex)
  megasas_add_remove_devices()
    count =3D le32_to_cpu(
        targetid_list->count)
    scsi_add_device(...) [sleeps]
                                    megasas_mgmt_ioctl_aen()
                                      megasas_register_aen()
                                    ...
                                    megasas_aen_polling()
                                      megasas_host_device_list_query()
                                        memset(ci, 0, sizeof(*ci))
                                        /* targetid_list->count =3D 0 */
    targetid_list->host_device_list[i]
      <-- i >=3D targetid_list->count

Because struct MR_HOST_DEVICE_LIST annotates host_device_list[] with
__counted_by_le(count), indexing host_device_list[i] with a cached count
after targetid_list->count drops to zero trips CONFIG_UBSAN_BOUNDS (or
panics under CONFIG_UBSAN_TRAP), whereas the previous loop stopped once
targetid_list->count was cleared.

In addition, targetid_list->count is read from a DMA-coherent buffer without
READ_ONCE(), allowing the compiler to reload it across the bounds check and
loop calls.  Without serializing or snapshotting the device lists before
unlocking reset_mutex, the concurrent megasas_host_device_list_query() can
also produce torn target_id reads and zero instance->ld_ids to 0xff, causing
megasas_add_remove_devices() to remove live logical drives via
megasas_remove_scsi_device().

Reading targetid_list->count with READ_ONCE() and snapshotting the list (or
serializing megasas_add_remove_devices() against concurrent device-list
queries) would avoid both the TOCTOU and the __counted_by_le violation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222013500.1464=
892-1-sweeti.vandure@broadcom.com?part=3D12
