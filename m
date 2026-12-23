Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013633;
	b=SvheK5uqIicxqDs3+6abZq3fNfwpxlRrbaN+vVXK4jtOM5um3k1Jv8BswvBIfDny4tWP
	 VCZrnS2ueyn80X9By7Zrz57UgjAvs2djfgMQe3wxEFZfGHGVJVRSe5VoZBHZdu+l2dhmt
	 TYlvAiS6erdPum0bIu92aBd2QZlBZw653RgyZIh6AVztPcRTL86TtOKnE4lSwALtx77ON
	 UmsijeAN/OZqIYDikXYmEDzT8VCP9bbQdH/oAvKFIqSoQvPxsW4j8PrmgzeG5q/qj1fTy
	 NMeBuFBlM+zElyNXgkKmgQDs10ciZxFmW3gNIK6a+QH0k0G+n6kYILVEx66DxmC8zJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fG9Das6A1wegMtb3KV6GsdvVkeZ6QR8VwN2PQp0aNvM=;
	b=5kRIOPPbzpP9rK5wyZ/Pc2UtGimvz7VR0Oai4ONfSrwpVOObIa2SjiZ6+UrVOccS6/+6
	 NI3ZY6kOqtD9TjJPOHqbG4iTcez7LxXHckM6Dl58jb5Jmf27ALKpggYXOlKcnlHlI1OqP
	 DSr4HbSiczjYv7ozeKHE1StxvQNZt7NRfEJ8xZ556zB9amrfOrCCxstEKzT8yKTBI6TRd
	 QXkjDEPVfHflkgiHxf4LlbZaMbAF5wMMMm9TqCl870/qV2uoMR9BmMMfD14G3XRZ3Fg14
	 Q9OmkMOlpfMIWiqkiCS16FY/BUB81tqGkpK1i5PSiW0Ukt+vbzZTna+EIqhC/5IGpEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUb+x3hk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF77606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUb+x3hk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE3B1F000DD;
	Wed, 23 Dec 2026 08:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013632;
	bh=fG9Das6A1wegMtb3KV6GsdvVkeZ6QR8VwN2PQp0aNvM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lUb+x3hkqUT0KOMfU0u8ueXw1OeRxE3/sc2GnjzWGXK/tt8M1s0s8n38gpiqAxslZ
	 z8qzzPJ5blCvuTEO43blxmYdX57FWxZsmhLVNvUd+vYKpOhjd1IWSRy6yuLLZz0+Ok
	 XIdmBcqrRVgDJjXwOhxvAjc7o5c4NEW50/Ej3BfcCur/IKLGOQtl0Rj9ZAj2jsTJ22
	 018uMvVD73px7I4xyNO3ITJRnFy7QgTjn7YnzN0U3Muw+9giloRjVHR4varUALew2w
	 7xuTAihDmry8YFgZxBuTo77SbHdWAsGlowCo8mnt/dTWDibJf1TSNsSthoyM/Kw71r
	 qxEyglyWKWO4A==
Message-ID: <sashiko-outbox-285779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: qla2xxx: Free exlogin and exchoffld buffers in
 qla2x00_mem_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179801277967.3145053.8155719947455161012@gmail.com>
References: <179801277967.3145053.8155719947455161012@gmail.com>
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
Date: Wed, 23 Dec 2026 08:13:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: qla2xxx: DMA-after-free of offload buffers on
  probe_failed path
--

commit d80be1cf742bdeb4ea79133e217424287575750e
Author: Alex Guo <alexguo1023@gmail.com>

scsi: qla2xxx: Free exlogin and exchoffld buffers in qla2x00_mem_free()

This commit calls qla2x00_free_exlogin_buffer() and
qla2x00_free_exchoffld_buffer() from qla2x00_mem_free() so those DMA
buffers are released on the probe failure and PCI error teardown paths.

> diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
> index f4e33d3e29abf..60ef126afbdd9 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -5105,6 +5105,8 @@ static void
>  qla2x00_mem_free(struct qla_hw_data *ha)
>  {
>  	qla2x00_free_fw_dump(ha);
> +	qla2x00_free_exlogin_buffer(ha);
> +	qla2x00_free_exchoffld_buffer(ha);

[Severity: Medium]
Can this cause DMA-after-free on ha->exlogin_buf and ha->exchoffld_buf on
the probe failure path?

When qla2x00_probe_one() fails after qla2x00_setup_chip() registers these
buffers (for example if scsi_add_host() fails), probe_failed calls
qla2x00_free_device() -> qla2x00_mem_free().

Unlike qla2x00_remove_one(), qla2x00_free_device() only disables host
interrupts without stopping firmware or resetting the chip, and
pci_disable_device() runs afterward.

Active firmware with PCI bus mastering enabled can still DMA into the
freed buffers, causing IOMMU faults or host memory corruption.  Stopping
firmware or resetting the chip before qla2x00_mem_free() on probe_failed
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801277967.314505=
3.8155719947455161012@gmail.com?part=3D1
