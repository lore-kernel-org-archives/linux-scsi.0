Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873966;
	b=hagXrnOog8SB6cBnGH/B2G5yRdZYrVqsDc26bjSx+UrlWarWpswCHVJWzai4trsPYTbq
	 jgLrcZnfG6cFp0CTXtX31ZQJXGI4SR6PZY4pjGb7duaQvtvBQJ56N3fxudai0UgSJbERk
	 TGSFDBsC9wrl3yZYJDi2QZmkkUyEmZmFzGZ/bq/RRClJB26fnYT3glCY2HHfS7usikEIZ
	 UBRAAmY7b2cXWiYFspiRGou7Urvy4Omlabxtfec8gWC3YglSoQYiqCToNbiqddvbx3tuJ
	 xZ28f00zF+BdxX7QF2znOTvgmK2al+gAPncoe74CtOJIYHrzi0PTs3bn99prnCFe35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873966;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=bfP8gS2+JPQhXNRfS9jvsmY+LtK4yBnONrfxmfhjOdM=;
	b=GAn3Ou6m76wQQ406MUxETZEiTnyqn2ry0Z9qdgbgvLvYk1dTCB+RGl1/ZR0Qcu56qPrL
	 L8yQLFy8Pa2z5fA7nPhXbdfKr8jBqbkbKI/9unR03RN2uyoAruJVRCSQFVBHWWaDdQLXA
	 tv/PNdy+qVXERF3SMCB+R5S3h6tfbTZfHGcaaRPufo1zYYyjFDQ5YdJr5LtQ+NflAu3QF
	 SeCAk6dEGVuNC82b5zVA2DxALq3c+UJcjeHXm2oJovniZpTO/26RCUd7cAgTQJxJN1sQV
	 qWshpwgyt8XQXUwSxbTzOY5IGi13/R1dDFZOcaddhy3UR6sbLf7bwozVbVtAF21/JmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EAP4KLRS;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C7C608BA48
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C7C608BA48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EAP4KLRS
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f59c999af7so28565ad.2
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873965; x=1798478765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfP8gS2+JPQhXNRfS9jvsmY+LtK4yBnONrfxmfhjOdM=;
        b=Ui9djs2CL8n8lVb5ExBVvifoC/jPI59eiDXc67vO/wpzXoV8UNdTYfaWk0wyNwg80C
         ePS6WAYWMqNTlGlSZZSslS9zB3opQCmJujEV9dSUKXG1Ws2ovMs0fPgsinU0kkUGySsl
         xHoyxEY2Djyo28MhT5QpGu5q6LHbGaT/0uC6pGuSt4YSfgvYVid5alxY6VE/CVFx/Sph
         yf0tWqxW/GgQZSipRaFUycZB2ta3oTDo3ftIfCuMQAaLV0BX38VgGrHu4M6YfthFp+u9
         jFXOghUgECESkHEVxCe1s+n64WPx5jPgNEdjIfBmOHNIZ1draCVfkOvgSyub5HPnWjoL
         re3Q==
X-Gm-Message-State: AB4q+uFUpmDP03+aJ/OL+llEbImLxwrT6ImbRqgu2AgD9KXYt3HeS4q1
	H3WvV1Nw6QVfhmDRIWcWW6U+hLqksx/HRp7PcJI9Nv3Rr4w6nFA/+v+WpjXD4RbpGwLId25WKl0
	XoAHiSmTlmChHNVWmqZiKej84xD5f/obAnPVYl7ZGWuFhWyRQ2kq/XQjpGb9zKJwF3HBl0JpkFE
	uyePSEcVIwlmr1FR4p8uh3/X+2JSr6HRgGeofhFSUeBhtEl951sW8g/B+VYzVdqFKES0orvUXdM
	5jlt2YghNMKtwOXSLo=
X-Gm-Gg: AZFdTZcSYrpx+X6w0YRZ8gZMS6OWHubvBDHwPKexJaX2hnOCV21luGt0IexosypfMyO
	awv4CRVajVJijB36BPakw+Rmixv+HhKgcJu8wSs+1dulK+sv733O0LjtP1pK56Yrd1P+++yIeJg
	ifEw4nqUFfLGZHaj3VDIqK1zKSAf+sb2iR06Q19q65mItIYuQTVqBNiZrDg/mtm30E6ZhBXRHjx
	KEPciaHB+2Mx8ox3fMwSj6WehkN1XbUzv3rpQfyKJNoI5OxWWTWjj+HAy+wIClT6V+aX5ekGtaX
	NdhRgEFkrvFjWXNyY47v7zTYkzTJYXe6TVrL66z6Rbf1J+8YWxR/8Jt8s+iTxWjKrlsI0+L7uc7
	HLrEanmb/7mSl/rypZNQh2AaOKa8naTnCKbed9BbHrt3hoW3cxUu2iiR69znrmGUXo90zUoGe+A
	9HZjzjXvN4vVwYPZ6LrH7ElMj+AXdWKcvdz2kj/ygUSDhQSbw5kNg=
X-Received: by 2002:a17:90b:4ad0:b0:3bb:a714:b459 with SMTP id 98e67ed59e1d1-3bba714d49fmr1307952a91.33.1797873965233;
        Mon, 21 Dec 2026 09:26:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c52cc9bsm3072550a91.2.2026.12.21.09.26.04
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so4366256c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873963; x=1798478763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bfP8gS2+JPQhXNRfS9jvsmY+LtK4yBnONrfxmfhjOdM=;
        b=EAP4KLRSqIbfRiR2Fy0yqd6jhtxvQA9l6uN/cwa9JdL6c77rQ8Dw+uDpl459VrRIVS
         Dd8lu0brw95GqLHzib106SnL/YXRg9iqQlzUqFyhPa2Tu0wN7ZdSJNkLTasCPcojz6jb
         Dn/V1swnfGjsN+g6PnkXWtdYuLY6Oii/y0B2Q=
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1c14fa2945cmr8185946c88.17.1797873963389;
        Mon, 21 Dec 2026 09:26:03 -0800 (PST)
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1c14fa2945cmr8185917c88.17.1797873962653;
        Mon, 21 Dec 2026 09:26:02 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:02 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>
Subject: [PATCH 00/12] scsi: megaraid_sas: fix out-of-bounds accesses, leaks and teardown races
Date: Tue, 22 Dec 2026 07:04:48 +0530
Message-ID: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series fixes a set of problems in the megaraid_sas driver:

 - out-of-bounds accesses driven by user-supplied (MEGASAS_IOC_FIRMWARE:
   patches 2, 3) or firmware-supplied values (patches 1, 4, 5, 6, 9, 12);
 - resource leaks on the probe failure path and on cancelled hotplug
   work (patches 7, 10);
 - a use-after-free on adapter detach caused by tearing down debugfs
   after the memory it exposes was freed (patch 8);
 - an incorrect struct type in the debugfs release handler (patch 11).


The series applies cleanly to both Linus' tree and mkp/scsi
7.5/scsi-queue (60a37fefc2cf).

Sweeti Vandure (12):
  scsi: megaraid_sas: validate firmware device/target IDs before array
    indexing
  scsi: megaraid_sas: validate sgl_off against frame size in
    megasas_mgmt_fw_ioctl
  scsi: megaraid_sas: free IOCTL SGE buffers using the saved DMA handle
  scsi: megaraid_sas: clamp SR-IOV VF affiliation memcpy to buffer size
  scsi: megaraid_sas: clamp firmware sense length before copying to
    sense_buffer
  scsi: megaraid_sas: bound RAID map descriptor element counts in
    MR_PopulateDrvRaidMap
  scsi: megaraid_sas: fix memory leak of aen_event on cancelled hotplug
    work
  scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free
    in detach
  scsi: megaraid_sas: avoid can_queue underflow when firmware reports
    zero commands
  scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
  scsi: megaraid_sas: fix incorrect struct type in
    megasas_debugfs_release()
  scsi: megaraid_sas: validate host_device_list count before use as loop
    bound

 drivers/scsi/megaraid/megaraid_sas_base.c    | 272 +++++++++++++------
 drivers/scsi/megaraid/megaraid_sas_debugfs.c |   2 +-
 drivers/scsi/megaraid/megaraid_sas_fp.c      |  18 +-
 drivers/scsi/megaraid/megaraid_sas_fusion.c  |  16 ++
 4 files changed, 221 insertions(+), 87 deletions(-)

