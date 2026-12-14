Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253379;
	b=mzdrQNSvLJdu0ZEexxvhlcpC5+fEUEub9hbLx9kn5pcg9TC7l2dKSn/r2JKHLub7z3/7
	 Nzmg08yeGwDU26zTDymIm9XQ2e5Y76wgTZLq6TaFMjo8ItpIyikUi+1d8KXPoKqXGlsLI
	 Y6lsGjbybcZWi9Ubt+DsvCeV0nmZvTCRqRaNfL+pbw7FcJ5pcfOdpymvskvR8QtpX3UCB
	 U6D0b58pvfDtJYPrBKLYylF0TRQU7Kf7Q2Gxhk44++USs/cMm2xkucjGVikX8GR2ji6aU
	 VQyeQ5OWpSGrkc9RUnZF2G4TbZ/s4HgyE5Je4+h39N/NfXIWtVv6HwnUaceoDnB5mHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
	b=Ui9hnTnF+xFKhOfjN63lpI8UA/ADC9xi6x8VTzX7OtSUhuWai0vfSwvIkPeOo4gYqq4f
	 W0wi/j9ODDJnn1bW3MRmI2iTTW9s8dzBxC3RnDdBPBQDi2bCPm05as+o+ekdRFHACCiKB
	 NM3XWrUIbStE5LJs0pvmj04zQuSjMUZKwgV3XeITsIuaUbFnf8vOF+rz/QeYJO4GKqsFi
	 QAYvV+d5QLOMzXvne9ZmXi9/mOL6MVRMu46vGtmRGIoTC4mZqPGvnrcYrXXdIXih3VpaN
	 FBOcDLkeganwEwayqUPDoxU3LcS9K3YztUJnHjGivzwKGatMNvkOQsRYl/eJ8iOiBEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NFj/18YQ";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736A5606A68F
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736A5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFj/18YQ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04f61282dso16632875ad.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253377; x=1797858177; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=NFj/18YQCYv1iCSQrn3g+iuw3g7i/gFKdIcHL3Gi1CBJyFoJ65fG9ISGQf7F6GhCLf
         PQH2Yhy1j1er/vq80UGmOiEnBHYNSnhBpi3zRxMexyOGopwIfWYfwV/cIIKFrZHjOn4M
         QQDul5D+MmgJdQlRUVDAbasZfkEM3fj5lzZRX30X8AgDCY0hPh8Ii+uMf9zol/UcwVR9
         KW1MmPFhmLaH0BjC2gWReOS+GatzwBjjBsK25lg39KW+2eAazIiFNQIUq6LbRWoJL84i
         0Yr98X7561PO+eoj4mFuyfr4Y47SbZTYTAEy4c6u7NG/MhvVSrZ7VR3mc+41VoVuAht2
         u7dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253377; x=1797858177;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=vOG4GrN68iGyxdbiKphq/kkH0ONWyv1O92DkY1rlG74HaBOjVYd03d1nKMY2ZkuTJW
         7GjQGXKzGkZFo3eFfhGOafldGql4zUpqQ2EcdY6EU0NzPGhxJxkmxDeXOERIOCyfednA
         d8Pqh5yF10dYukJ/SgaVHXl5U1PhfpHJOKzvtXDqcuMXacuYpIXvH1QwP11HM1qUK/fy
         T03DAvRF0UHvWY61/yplR2jmoRBTWb4dYrCr/l3X9pXVyAZhimjAu1q/epRpN+rHa67m
         cmhyGrGhaA80IE2rm9gK8ZRmnN7lG2atwhzLXSGTsRLiEMkvu+MzBueFAhPBBJbVLQ+H
         mrxw==
X-Forwarded-Encrypted: i=1; AL+hErHztBCIBOUM45GrF2DLeqdN+2KIYI0L4L+ZtxZsuac1rHQfPOEH4HZRlYp95diR90Je+XFLJYczrvW8@vger.kernel.org
X-Gm-Message-State: AB4q+uH2bsXKsSc4xomh7b60QQf2QvUKdlgvWisXC/VNfS2ppUl7yLgr
	ZIzB+Wzf/NICgjLSah8zYwuo2Wyp2aGMUSA0urZM+p+uJCHJpTqzWCIN
X-Gm-Gg: AZFdTZeBHfDnRYHJqecvIhm77M+Tj0sjsmIkD3nvSGXL6SoS9sTBgk72tBNPSGuU0ID
	GAtg8oZ7r/iT7Q3aB8M2WNWEO2lyr7V3Mq3GIlk6F7YodmVW1PW+3dUqd+J8VEnLaCRgEH4++6c
	p25AwWcd1AsqOOE5gtJOoOBNtp/XrY8K0ax3rWMtsqDUinrC+TDf6uIR+cA0cL4Vjlj6kj8jgMj
	JgQP/dcQ5wVYGlKEvTDtEw6p78nimAo/OKnC8I9YJV9uHVialk4DRnqBjxWyecV2mDY/SMSTHxw
	pCrPuyUn9d8k4IHBvCF78EcBdBPcLVXWZTpp1vC2dcsaGHbnNHd/T8vp/f9elrNq8tf1yJiUmYW
	pVGX8PfkovjeNgUXPVlm40/JRFZHgbe6+3ezO3vKusd8R7CHeQxDExmI1vjKFba0CMZ37fQ0ELE
	PGTA1Dwo7EBJh8p7LhTCAOBg7RNI1Kc98vq1OwE4NGmLx065lM8ozhMMi39UHOyOrNzW8+0qcc1
	G6GaUK72DUh3/Uq7vAM7aHI0lAWMDimHFTiG5Lkr09aywKRNkO56UGwA1aUT3oZeAerM+ItsyNf
	x4T/h97Z1P/UQKQ7djXJ1f/eIxw=
X-Received: by 2002:a17:903:3da6:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f4a92da396mr38187265ad.38.1797253376479;
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/6] scsi: ufs: exynos: Fix ExynosAutoV9 link setup and
 clock gating
Date: Mon, 14 Dec 2026 22:02:45 +0900
Message-Id: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPXoH2sC/yXMMQ6DMAxA0asgz7XkBIREr1J1CGDAHZIqThAIc
 XdCO77h/wOUo7DCszog8ioqwReYRwXD4vzMKGMxWLKtsaZB3nYf1OUU1g7zpLgETUi1Y6oNNZY
 6KO038iTb7/t6/625//CQ7hmc5wUqobJ5eQAAAA==
X-Change-ID: 20261214-exynosautov9-ufs-host-03ae03104209
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

On ExynosAutoV9, five local DME writes fail during boot. The first
link startup also skips PCS programming because the driver has yet
to read the lane counts. At shutdown, accessing HCI_CLKSTOP_CTRL
after the core clock stops can hang the system.

Program the UniPro clock period over APB and skip the unsupported
RX sync mask sequence. Read the lane counts before PCS setup and
use the standard RX selectors. Gate and ungate the internal HCI
clocks while the core clock is running.

Track PHY initialization and power references separately in the
Exynos host driver. Serialize reference changes during suspend and
link recovery, and protect the PCS override across all lanes.

---
Chanho Park (6):
      scsi: ufs: exynos: Program the Auto v9 UniPro clock period via APB
      scsi: ufs: exynos: Read lane counts before Auto v9 PCS setup
      scsi: ufs: exynos: Skip RX sync mask programming on Auto v9
      scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
      scsi: ufs: exynos: Track the PHY references held by each host
      scsi: ufs: exynos: Fix Auto v9 PCS lane programming

 drivers/ufs/host/ufs-exynos.c | 285 ++++++++++++++++++++++++++++++------------
 drivers/ufs/host/ufs-exynos.h |   8 ++
 2 files changed, 212 insertions(+), 81 deletions(-)
---
base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
change-id: 20261214-exynosautov9-ufs-host-03ae03104209

Best regards,
--  
Chanho Park <parkch98@gmail.com>

