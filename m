Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285672;
	b=xLxhOHAn9h8DLVz/nKvYmpkA7fV2AYJUln1a+RkG6n8YJOrh4/EwCGYVVDji0+vpaGFJ
	 os3OL352TZHsfZzBLeTVoQbxb7b9Ioxp/PpZ13b/DCPKLuyIBD+ULv0MshQrE8MMw8C3D
	 oXf3yyZthQLzaQEyxGwBFzSO2RlSHwED6AxCLuip//GNgTJHkcf7UaVUxy7y/5Yl9By+o
	 7sBUtygJFMbPIKdeukdBj/SPNiqxeSMSHzYrByFP/wHkxQ1ps+JDnnmB+3WF4YiRO2DNf
	 yfmX95exh3KKy1zISUKJLFu3KXuIj/PQyWJH2tM2Wdll4cLS/ivP6sid3CUFgYD9RVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285672;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IPZy/HS0ZnbqkHJan2tJ5eUBmmNz0ns4hWH+8lhiyyw=;
	b=Yj0QZ9zOICal10dh/4W5ZrcQUx+GRnSuebDzesn+UTckKTAdz3CwKGLOnpHC7aJBhv6x
	 xT3KJziRO4ToXt4L8gzUiuSrZSAvtOJrI7IhOSj5vCvLNfDKz7q5C3M02PEjMQtRu/xA5
	 j3FVcYU19nsvU8c+Gn1R3u8f9kWwtgDEfbIsFWnq8rWQxEKiMtpsB+1Iz9SbHbb1deICS
	 F+VtMdKClnaqp35yXNUA23Cs5+waDGgf6HVhR+ZA3M5iDaIbMO3jgUEmnmKZDxFC9XUyY
	 bHZfC3UW1bOo3F+AfWZKt3LEwWRTe3yu31eNdt6C/PEdFT9LiDzTcxf6++PTBphSOFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxrLdCfY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3C4606A321;
	Sat, 26 Dec 2026 11:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxrLdCfY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285672;
	b=jWnacS40ZGNp9HJkJyJeFWeX8dyJFz0JJ4KQIshPAtv2G2TiM/xSwHVqQ7RxJ/WcSCSH
	 YghpCA5GYU785vR1cnLMMMUCx/pSz72OaxkdXjbOVdZQx4iuEaqAx7g2mzSZV4xnLfDkB
	 o/+czMoSK3QP+N+8IcufJdlyQibdoVXaGxh6DZVGSHnUVgWhcXG9kwCdtiTxGubYWZYlu
	 QXGkQTm0F57wIyhy+cOu04MYIHsaKZhzPZOPx18Co2COVutYgmKYkev0kkebjDjl8qfjl
	 rZ/ICSdCIsTCXs9nd7ltpyTrNCwj/CDFEoQzCYBAe4ymofA790R3WhdO0mqdFMR5LDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285672;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IPZy/HS0ZnbqkHJan2tJ5eUBmmNz0ns4hWH+8lhiyyw=;
	b=B5uFhqOSmeiEyKutU/OKnt3EpjfCUwC3PPRS3t2g7VODurj8exJVnxt6iVXOUvkGqBf5
	 +fVgWSlme4jqXrCStmz0mOc0oz4wcDpuAaBx1QuRVyB+B+OzWbxD40a+TFjDEzWS0GJLg
	 btaLn7LibZflUtYjkUsNg2mgeBbX5fTVOgLZJxKX47ZAj4CSMytyggxFPZidgox1qd8Vh
	 3D8EIdznPgfkE7GVSoovPq1hTjABLdIKYq1JQ64d/q6DZW2Y1+gNakcTXD2ifdkRWT0v9
	 omodEpTVlAAx+r3PdIGGi1BpJWQ8NHP7iAYjn+/F/TIKWLLXdw+NjyNxHQbwjE1yGGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF80D1F000D9;
	Sat, 26 Dec 2026 11:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285672;
	bh=IPZy/HS0ZnbqkHJan2tJ5eUBmmNz0ns4hWH+8lhiyyw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hxrLdCfYznK2DKPGpBCGqv2LYgKyQoT0ArNb3zCfS/x1NM5/SqJP4QgFH3rvvV6o+
	 dS9ncukVbIrE3jHkZFPfusCNY66lZ//WyGFq8aL/1HEvmyNg2hqjbPM5EmnkMZUQ16
	 Hj7ZOaiN2rr68PrqlEgOC1UZQgIiU/vk6/9QNdsT9Lvk+NNYKVGpG18FsPe4S1U3F8
	 Y+2JDT8waL5Kasfwe84Qe5hC/vPIjsyWdBeUKr9GS/mcSGDZelpMMAkqx/6RHASfbp
	 jqeKbM3z+GoIj69/bcvzNaS3utpRjHEz9KTlUIs0E2b9qtttB0a6beXI7RrZSXuvwl
	 4jO93Q+qTAcpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CA0E57C15;
	Sat, 26 Dec 2026 11:47:51 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] scsi: ufs: exynos: Add Exynos7420 UFS support
Date: Sat, 26 Dec 2026 11:47:50 +0000
Message-Id: <20261226-scsi-ufs-exynos7420-v1-0-558d7df577f3@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2iallA7xVwyLPqZaE0A7YDCEf
 7eKy5Oce+4GTDkRw7naINMrcZrGAvWpAn+z45VECoVBSWVqpYxgz0kskQWt73Fi1EqKBgPq0LR
 amhrK8pEppvVXvfQH8+Lu5Odv6m9kei7lbj40cJZJ+GkY0nyupFfOIyHGzury2wYTbINW6q5QJ
 AxBO1Ia+n3/AEJVMCrDAAAA
X-Change-ID: 20261226-scsi-ufs-exynos7420-37d74d354061
To: krzk+dt@kernel.org, robh@kernel.org, 
 James.Bottomley@HansenPartnership.com, mkp@kernel.org, conor+dt@kernel.org, 
 peter.griffin@linaro.org, alim.akhtar@samsung.com
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, beanhuo@micron.com, 
 stanleyjhu@google.com, devicetree@vger.kernel.org, bvanassche@acm.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285670; l=1399;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=KF8PKJV6nfPHaKzqMNRf2S3oCbr3HsPVSYbLss4r4AI=;
 b=3nKb38Smzjd2Ys6gDdGTqhZFXIiH+LrKgHVtKVKEM3KFN4SMiK5I7n/5NPWKDjsBii84x4F92
 ZT6ZHPAEsumCz1ipOt/BeiQ9pY8LVrZ7GZ+zqrNQaBwTrtQm6uGZz8P
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

This 2-patch series adds Exynos7420 support to the Exynos UFS host
controller driver and its DT binding.

On Exynos7420 (SM-G9209 / Galaxy S6), the UFSP register block is owned
by firmware and must be initialized via Exynos SIP SMC calls rather than
direct non-secure MMIO accesses. samsung,exynos7420-ufs is therefore
added as a standalone compatible without a samsung,exynos7-ufs fallback.

Related changes handled separately:
- APB clock divider and clock-table validation fixes.
- core_clk PRE_CHANGE/POST_CHANGE notification ordering.

Testing:
- The FMP/SMU SMC bypass sequence matches the vendor universal7420
  driver and was exercised on SM-G9209 bring-up kernels.
- This v7.4-rc7 series is compile-tested only (arm64 W=1
  KCFLAGS=-Werror) and DT-schema checked (dt_binding_check).

---
Jiang Tianyou (2):
      dt-bindings: ufs: samsung,exynos-ufs: Add samsung,exynos7420-ufs
      scsi: ufs: exynos: Add Exynos7420 UFS support

 .../bindings/ufs/samsung,exynos-ufs.yaml           |   1 +
 drivers/ufs/host/ufs-exynos.c                      | 104 ++++++++++++++++++---
 drivers/ufs/host/ufs-exynos.h                      |   1 +
 3 files changed, 93 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-scsi-ufs-exynos7420-37d74d354061

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


