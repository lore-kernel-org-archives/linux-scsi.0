Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711695;
	b=KY26G+pvhyXinvqmY6OFx7GywntQ5SAuK/Icf1YLVQd/OFWs/LPpwpF1VYQk6xMi2H4w
	 Kv3cRscBi7kDKw3o9U45pjUQW2VrUhuNH/mG6W5ci4ebKv2TBcg++FDqxL01PzznoWp18
	 f0Zm9rXI3ZmdoVUWFsOD42wuumKnTFuIReAh4jXRzHJrht1tLJHWA3onchue4WCmvgQ/8
	 VKBGXgdpp01qzc0KYUUBAcG7IzvCQtVtxQk05M229VFbStvWwXLRQrkisMINJUld1ohSK
	 leVZaL2aPZbld03e10Xb86HmO/lRQGo53TYqHQL23cICmEMmG7MNmZ8ngvAQICofcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yw2RDGWGpKFkS/JnCPakVpkrZsYfqjJTOLlfG2g5a68=;
	b=gTiLcH7Np33u2E04mEX7q9P5fI6agUPlaIuKfKDUgdhY75gktUvOf+7IGUgwDpz342pB
	 SKHBgpW+YEBVnSCD9SwvJswVP0IwYvkHvf5aR3m/aiV6A8VIFAZ0uFWXIxZjIbfIyhCK2
	 PubbfD62iZVesWplDaK1xZ3nk/83455JMtgA8N22qS1qT4lAO+r/R1i+u7K07gjjlbB1p
	 ZtMymBwelxSCabHrr1yIZuN6DBcXQkv52v/xoEH5apxgZc0uVy9b9X4uwWclOO762kjWc
	 AaN4DaaPnQLQUsmpHqYbSsk+1MoSAOOHKInldr76UveGrrPDEqmH7IPuVH34ZQRZhaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo7fnrZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAFB606A31D;
	Tue,  8 Dec 2026 06:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wo7fnrZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520C01F0092B;
	Tue,  8 Dec 2026 06:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711695;
	bh=yw2RDGWGpKFkS/JnCPakVpkrZsYfqjJTOLlfG2g5a68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wo7fnrZXKVMT0m8l43aqJi8kB9AsYHs+wy3vLNXYhVku+k6q8CrVDtWWudpCZ6Zoj
	 x0FpCnvJ05oArVZ0TOm0qQKim6+Sypyrr779tFsuae8bGTYPy7RVpLZT+4A1NZnh8W
	 34BGzhctqgh0DjKa7gIZ3N60UvtJU9Jd2uJE9VXTDjSME8tj2CGrO3X6CfxtpaL8vy
	 ZlIqYrMoYAASJnuLeC1q8qwdfecVujgy/HaQgbsRHrtnmzCLoekfpWv0tVLP0TFeEH
	 L6uuorEed+InI9IyR10WfBnOSHmqBdEECuLr4f1WdayNroi80R1M6IJHxOqMw4CPrr
	 WXKpnfwZBy9Jg==
Message-ID: <sashiko-outbox-255872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] Drivers: hv: vmbus: Reject oversized packets and
 cap storvsc transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shradha Gupta" <shradhagupta@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-scsi@vger.kernel.org
In-Reply-To: <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
 <20261208061254.755309-1-shradhagupta@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 06:34:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: storvsc: missing lower bound on max_xfer_bytes in
  storvsc_probe()
--

commit 29b26f8f0b5d8af3e913d7fe7089c6a96db973d4
Author: Shradha Gupta <shradhagupta@linux.microsoft.com>

Drivers: hv: vmbus: Reject oversized packets and cap storvsc transfers

This commit rejects VMBus packets whose length overflows or exceeds
VMBUS_MAX_PACKET_LEN in vmbus_sendpacket_getid() and
vmbus_sendpacket_mpb_desc(), and caps max_xfer_bytes in storvsc_probe()
so storvsc requests fit within that limit.

> diff --git a/drivers/scsi/storvsc_drv.c b/drivers/scsi/storvsc_drv.c
> index 58b6ae96d03ff..3ee526788f7a5 100644
> --- a/drivers/scsi/storvsc_drv.c
> +++ b/drivers/scsi/storvsc_drv.c

[ ... ]

> @@ -2063,6 +2075,7 @@ static int storvsc_probe(struct hv_device *device,
>  	 * protecting it from any weird value.
>  	 */
>  	max_xfer_bytes =3D round_down(stor_device->max_transfer_bytes, HV_HYP_P=
AGE_SIZE);
> +	max_xfer_bytes =3D min(max_xfer_bytes, STORVSC_MAX_XFER_SIZE);
>  	if (is_fc)
>  		max_xfer_bytes =3D min(max_xfer_bytes, STORVSC_FC_MAX_XFER_SIZE);

[Severity: Medium]
Can max_xfer_bytes still bypass the STORVSC_MAX_XFER_SIZE cap when the
host reports max_transfer_bytes smaller than HV_HYP_PAGE_SIZE?

In that case round_down() produces 0, leaving host->max_sectors set to 0
and host->sg_tablesize set to 1.  When scsi_add_host() runs,
scsi_add_host_with_dma() overwrites a zero max_sectors:

drivers/scsi/hosts.c:scsi_add_host_with_dma() {
    ...
	shost->max_sectors =3D min_not_zero(shost->max_sectors,
			dma_max_mapping_size(dma_dev) >> SECTOR_SHIFT);
    ...
}

Because vmbus_device_register() sets a 64-bit DMA mask on VMBus child
devices, dma_max_mapping_size() returns SIZE_MAX on non-SWIOTLB
direct-DMA guests, turning shost->max_sectors into UINT_MAX.

Since storvsc sets virt_boundary_mask, scsi_host_alloc() also sets
shost->max_segment_size to UINT_MAX, letting a single-segment I/O larger
than STORVSC_MAX_XFER_SIZE (such as a >256 MiB hugetlb slice registered
as an io_uring fixed buffer) reach storvsc_queuecommand().

vmbus_sendpacket_mpb_desc() then returns -EINVAL.  Since
storvsc_queuecommand() only handles -EAGAIN, it leaks the kzalloc()
payload buffer and returns 0 without completing the command, hanging the
request because storvsc_eh_timed_out() always returns SCSI_EH_RESET_TIMER.

Enforcing a non-zero lower bound on max_xfer_bytes (such as
HV_HYP_PAGE_SIZE, or failing probe) would prevent host->max_sectors from
being left at 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208061221.7550=
16-1-shradhagupta@linux.microsoft.com?part=3D2
