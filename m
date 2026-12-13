Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203728;
	b=WCuRgnU2Fct1JunSiKg8KMvyAfgLLLmeJ8CIwbneRN4XhSkmUEHKcE6PIsVCm8Ej6k7E
	 CBxIjlfgCFmO2UbZoQ0wuVW9U8+pUU3nXdtnFsqh9QbdgA/n3BiIDrGnumCMac2uA/Y9Y
	 rBHO13F98EathyAXEhRURzROY2FLgY5d7xM0Jk5TZUEXuAE/On+Yhc+PPXyCvYXxvv7DW
	 uE3debFNaSlKYOidqaG1msN+7zeGp1uzdRKkd8k5XNloKqtq0o+kAQRVqmDPdNF7OAHIo
	 zaNupoh5NBx07Ac53TWKM71rZeWHr149cXrh4dcs9X+WrgnQvS57GX61Kp9BG9cNDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
	b=Ubz/Pfsum/lmKsbJt4T+SVkSIZ7CyjY1bKHZDbolr7Svk+vxUmCYVzxmM2VbHOd3UQuI
	 4Lko0+EM3J99TxIXZQ6QVYO0ErZ2UcaiFyt76JIB22pTN+YU/Zo+CPpBpO4f5zwVzvziZ
	 P5HtwJA9NkLrANrGZWssMrCSJIaZ9ldoeMR7rxKc073s3FcZ0qvq1mosmsH/b2aaNwwSp
	 Ga59soaMVCy8PabpB/R3mD/1QC3nt0t6bkbPAIEUgJQR0JTxycZCX1VN+6kjZk6lmVINH
	 b49ykwEEh+b+BQdyKVpFPrljWcOBc4cD4KPDbViJ1T8wKrNIfEVZl8Tz6tFqHAMotcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E0606A329
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7E0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qEbmZK9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3396829c88.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203727; x=1797808527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=0qEbmZK92k6LV4RqmP90DAf9nHsU8ovoQg7C81ggWGVrD8Yz6hU1HEq0g3noo6ZeDb
         VSsw8gnIKBUeawYCnYnsvYMX7V/UZO8VHt4ociRWMpchcVOy4HX1mcnp0ARzmNmboULj
         co4rW5qoq0/FwUto01MeQTMj7IZjXNEp7LGrvdNsr8I0ofF/xUHTuEMKGJnGX1tgCAfb
         nH/OHQBvMvM9m1CjP2gcWUuVuaaYvkHG6eKGqDX8rFX00NBhCGejdJDdFuuoQMn6NsWS
         +dx3uqiZXlmKIVHs+03UKFqS/16bUPw0G88zqc2M7W/OKskYrYEkKQIXTRWt9XYCkirh
         4Kdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203728; x=1797808528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEtNQHULe5Ku5fNV8vcwLexfx2F/2QNdCbVQbVJsxU8=;
        b=z9W8lgOyVxlk/0jZVeRcWkonbIuUUqGNUoWjdCkEiriqPUIb5BiU0hUa5Araj09pcn
         mmD2MIHiFDyj4iXbpGFfMvmXxnpfRAUl4A2hPVQZh/xOoIUH8ingIoGflikXEDUROB0b
         JSkdx/SGYn+NjZwd+DOIoRs1IaQAw0JpGSJ4PCyOULUeWPNGK5IU0bhFoG4+gACfMWex
         lfp0nOc1j2l4Mb0QUbUda0atFAi8e5fBRDlbIW9BsW56zs0/tCt609wWCgYQp32L/Jn3
         ND68YlDtlbLVmIMJczPiiFMhGf9vdPO9CGunuKdRp+QlwYqnRYAuDWUC/EeHxvHtQMGM
         sdHQ==
X-Gm-Message-State: APuU4Z/V7jCgn4daGR/K5+prsjgzFx9TNfSuDikmR0Y/DityOuXQFxBl
	KhA59ifGpKcVc1dM5gpEmAREDmdJFqeRVSeNLTa6J2zNqTHwlsKe4ccR
X-Gm-Gg: AZFdTZfE46UQTnxEA6nbZs3rt9o8RsyX6tcSYGCO9LypUIxIpjMwQqBkn2YycClq2Ox
	ahyqv1M+3RQhfekBi2/n9LE9R5jL2ZIWizabWGNMHp1iATqiz/QKOk5W2aYWZg06ukuVEoi2pPA
	7axVvrkiXpyMDMFYaF6kWvF7nDlONGnAB3uAjfAsHsAORx9nBKaZFYWMNAN5UK6AVbVhTR6klHk
	mLjo4kmHoAbaDKW6JsxZ1ko505wFE21a7qtOzTk7IvIyhXio9qdBTwMWkmPgDBmpmBHonx7cKZs
	5m0SioZk/SpypY0+JVh/II4YWv54coDjLvok3U2E9bAv+Ri5BlYLjrQiaRIk4uHLXEuQ/LsWzIa
	9THGevGSUuTi1thIZLO1fFgTlKfHJXj4beLJhhuYWiuY8Hciwzr6FT9b+jwnOsX+sEN6G1k/55h
	mq+DUb0PbytjiDan7CZyEVllbR3jqOlN7Fu4HKaMbqEmwisHHzC24EYwA7DzziYdQkl73TPmC67
	4tMS2sK1jk/1bWQp5EH9hwGMJIgkXRv7gBCRaUzGawD2v9MpZVuYL85rkpNPtGNweABrDTiam3D
	5gwMYIRWycAcFWxA66prhAwer7RRygOUgTfpT2Kr
X-Received: by 2002:a05:7023:e54:10b0:1b5:43f6:74ee with SMTP id a92af1059eb24-1b6250e20e4mr2885065c88.1.1797203727525;
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
Received: from kq.cs.ucr.edu (kq.cs.ucr.edu. [169.235.27.223])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm17068229c88.7.2026.12.13.15.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:15:27 -0800 (PST)
From: Zhengchuan Liang <zcliangcn@gmail.com>
To: Bodo Stroesser <bostroesser@gmail.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Andy Grover <agrover@redhat.com>,
	Nicholas Bellinger <nab@linux-iscsi.org>,
	Zhengchuan Liang <zcliangcn@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcmu: Fix kernel address leak via UIO sysfs
Date: Sun, 13 Dec 2026 15:15:19 -0800
Message-Id: <20261213231519.1506827-1-zcliangcn@gmail.com>
X-Mailer: git-send-email 2.25.1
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

TCMU copies the mailbox pointer returned by vzalloc() to
uio_info.mem[0].addr. UIO exposes this value through the world-readable
maps/map0/addr sysfs attribute, leaking a live kernel virtual address
after a TCMU device is configured.

This copy is unnecessary. TCMU handles mmap faults itself and already
keeps the pointer in udev->mb_addr. Use that pointer in tcmu_vma_fault()
and remove the assignment to mem[0].addr, which remains zero-initialized.

UIO uses only the address's page offset bits for its mmap length check.
Since vzalloc() returns a page-aligned address, zero preserves the mapping
behavior.

Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
Cc: stable@vger.kernel.org
Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
---
 drivers/target/target_core_user.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
index 481b16f3e61e..6348a5ef0457 100644
--- a/drivers/target/target_core_user.c
+++ b/drivers/target/target_core_user.c
@@ -1892,7 +1892,6 @@ static void tcmu_vma_close(struct vm_area_struct *vma)
 static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 {
 	struct tcmu_dev *udev = vmf->vma->vm_private_data;
-	struct uio_info *info = &udev->uio_info;
 	struct page *page;
 	unsigned long offset;
 	void *addr;
@@ -1910,7 +1909,7 @@ static vm_fault_t tcmu_vma_fault(struct vm_fault *vmf)
 
 	if (offset < udev->data_off) {
 		/* For the vmalloc()ed cmd area pages */
-		addr = (void *)(unsigned long)info->mem[mi].addr + offset;
+		addr = (void *)udev->mb_addr + offset;
 		page = vmalloc_to_page(addr);
 		get_page(page);
 	} else {
@@ -2258,7 +2257,6 @@ static int tcmu_configure_device(struct se_device *dev)
 	info->version = __stringify(TCMU_MAILBOX_VERSION);
 
 	info->mem[0].name = "tcm-user command & data buffer";
-	info->mem[0].addr = (phys_addr_t)(uintptr_t)udev->mb_addr;
 	info->mem[0].size = data_size + udev->cmdr_size + CMDR_OFF;
 	info->mem[0].memtype = UIO_MEM_NONE;
 
-- 
2.34.1

