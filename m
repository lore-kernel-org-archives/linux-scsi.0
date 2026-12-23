Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020730;
	b=p/WIIgik5gVliVNWZEzW61VyT8a8s+SZwS0hXU2bvH8Gn60qgSFI3KxFL6fiKMoQ/OMN
	 xRW6DkGxfPFq/tUSHI6GEGuzUUg/H5tWv2LKxjLlaQONuZD4HTApRMdgZB+P0/4WBjVj/
	 YZqVf0jb8Qlm3z1a+375BjnLALUlu+a0BgNurBt7ep2jvHnOPBxpd04RlFsEJDfnbvX14
	 OBxXLiXX49ke5FebYoa6DNoI9XSzSa21mMRruRTO5GJVfrCJoB7WaYjt4PVMVL59Phox/
	 yDmaH9+nKSqeieVEw5+Up1ebUcFwkCR6YTLb+xsOyYMitcIk5suLs+/+HwlZ2Bf05sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020730;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=ZCX/UkxgVA2GOzl8xqbIuYDxvCN4g0Jw7zBFIDwEpWI=;
	b=2RA6lDHzoLfnh1nEEgaB8NN8KA+FrJNZbJRHssxfjDX6AAIFzgFaUC8xrMFtNBExG+eN
	 CnT/xY5WwouzwvU9xwbeE1jZjtsVpXMo8cGdvhmCjVqFv7R5b8eVM8w0WuC9UPfs5gHHA
	 3+4pXADPzGXsmGc3ueYIjM0s0E7Gk0no6vNRw1MV/W6Cw+sJGertTKnJ9iE3e/x4pl5zE
	 rSL1UWJJyLdMA7F/a+xy+CupDtlc7t2ijz7+IIQwIQCN/yLYXOmx2hqaA3JLhr7yry+ne
	 D8FbVJi0RxCcMy023w3PQChYBq5J1JRrEl2g2HF+QKCqh6ZC/kNoMbsQHQLrBzaO+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Bt6KH9Qd;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D38606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Bt6KH9Qd
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1326924b3a.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020730; x=1798625530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZCX/UkxgVA2GOzl8xqbIuYDxvCN4g0Jw7zBFIDwEpWI=;
        b=oDVJwhKtGk88ALzu8s49FqYhI4QDZ/P2TFqfOGYnKsUi7yjJa0uIBu2EAE1elDRShV
         gPgOxAScz5P9bTGCBn0dcIARBU7fVNo9KTsm7Gn1JcL/AUs1wfeHbaj6e1iU/y7TELW7
         m6eT2Lta+yEMAf4ypb7CXPCyAlwIwIR4Kz8nN9r+COFNDfSbTVEye0CKub4nx0NK5jlP
         UCHPDTjGKyh1G+rqNqE2QxJus8BZoFeYsoNAGS/ndxfVwa/KzjQiX7fjlXJDjcbjk4ab
         5D2+VJV53qLo7sGMBPtRWEwbJlkR+VOe/NviNX4kxd7agrb1emTD5yJmP6arEWjhXFwV
         OARA==
X-Gm-Message-State: AB4q+uFLit5OMVlekNR+wIq0eHsUVjWFA/nlyqyilVRyC0b7G4ksQhav
	bo1emJWlcybluehM3B+vy0Jo7fnS/CXbNvoXk5xr3xfG3TsXjcB/p2uFiKcXixPqYGRVb7jmszL
	Qqn6uUfr1lh3zLkTPlon9u0pnnWbuVQpcLQH5pvFuLWCsGzSjxijm8eYHDaBmZT+S/MaFCXaaxj
	bH3pCm0GJbxr1iCMP/WQmIgkHfUsiqJyTVxbkcNteLcHFkH6jGSUgOVH4/GTnRkXQPBajlpm2Ij
	yLMS6ggLclWZ/zYiDY=
X-Gm-Gg: AZFdTZdlN8RBQJEUrVxT5VqeKCXY1qifQcfOLh+6VWWrWkCoUCLkg2fUinZrZMROjCI
	5pXy9dRdk981Vc8bDlut/u6EyTAFnbddF9fOSMjTT7c1MeHD7ye1JyG7OO7r4eU6xkrg+vAKx5B
	qLWoW9/aDIhMSMAHYGMjNhAWctEfSxaYUQ2Bpeh8fLYKdIN0JpjUYRgmppgGgw1hdHODGZ0kprp
	RDAWBjM5zLIEuOXdpaITOZaCRRpbybzlQEWl8tUUUOjHVitPgQGUiz0Ftw650iF/Vm3i09LuUcj
	FM4dccNTUlbuaQOr4eZa337CAvBmm8A/sjbYic7vYnimD/gLRKPA7WeytIOqxL1oEttqfx2mRf0
	VBeIrWvz07ztrb91xXmcrjqTITBFwb5Qf+U4I1KfL/MYsHUE0pUHq0x3I24jmFR0hl7dmFjv+oB
	mRVbXaCg0ehkqvEttDUrxQ8hIBFqRyakLpwx2eY0XqwKV8pqOJcUM=
X-Received: by 2002:a05:6a00:b44:b0:8e0:91dc:9944 with SMTP id d2e1a72fcca58-8f274e01fc7mr4627224b3a.25.1798020729631;
        Wed, 23 Dec 2026 02:12:09 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f246258b7bsm251232b3a.6.2026.12.23.02.12.09
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:09 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f51aeea895so24694685ad.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 02:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020728; x=1798625528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCX/UkxgVA2GOzl8xqbIuYDxvCN4g0Jw7zBFIDwEpWI=;
        b=Bt6KH9Qds8JaovakwagKKvGmidtB53FlfuoBbJtb6mnJQU+nhHySrSbsjhH257Ld8I
         qwqbyusVfyDvv8UT0hRmNV8kNsvR9Ua4mhBB2tBEGLNYKHN2AUqvoLY5FM/yUdrnlO6X
         6Vnyx6eWovUUdVsBcUQJ/c0ZLdtsQRrNbMgpY=
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44695715ad.14.1798020727901;
        Wed, 23 Dec 2026 02:12:07 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44695505ad.14.1798020727389;
        Wed, 23 Dec 2026 02:12:07 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:06 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>
Subject: [PATCH v2 00/12] scsi: megaraid_sas: fix out-of-bounds accesses, leaks and teardown races
Date: Wed, 23 Dec 2026 23:52:04 +0530
Message-ID: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
  scsi: megaraid_sas: validate SR-IOV VF affiliation size before copying
  scsi: megaraid_sas: clamp firmware sense length before copying to
    sense_buffer
  scsi: megaraid_sas: bound RAID map descriptor element counts in
    MR_PopulateDrvRaidMap
  scsi: megaraid_sas: embed hotplug work in the instance to fix
    aen_event leak
  scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free
    in detach
  scsi: megaraid_sas: avoid can_queue underflow when firmware reports
    zero commands
  scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
  scsi: megaraid_sas: fix incorrect struct type in
    megasas_debugfs_release()
  scsi: megaraid_sas: validate host_device_list count before use as loop
    bound

 drivers/scsi/megaraid/megaraid_sas.h         |   7 +-
 drivers/scsi/megaraid/megaraid_sas_base.c    | 360 ++++++++++++-------
 drivers/scsi/megaraid/megaraid_sas_debugfs.c |   2 +-
 drivers/scsi/megaraid/megaraid_sas_fp.c      |  34 +-
 drivers/scsi/megaraid/megaraid_sas_fusion.c  |  24 +-
 5 files changed, 292 insertions(+), 135 deletions(-)

