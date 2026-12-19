Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721033;
	b=kKeJGNZ/xHUIF4it0ckxduLBZa45si2GBtiJbOvWfxOb/Y3ozODSHeFp5mY5dVd0jQav
	 fmEW/OCl+G6f7NGlRLXl8MLaynCZa5xp0gW+E6pQvt0Q3AmpRH8Ov7VB1cr1weerj8eOz
	 CdcQKjHWS8plnorHJckpzLvIXDpcvPzrLnwu6pbhSoP8p48dPHLct8wVGx4q838fHm/yL
	 LNMB732ZvcQXqSdLDw8tSy3coSjzlQrqN9ljxc7EJ1VvMn+b6OOd1R9tVtylTSljpIC6f
	 9C6Zdc5SZek/roD8gqssCt3plICC5w3+qgsANANADbxPEeIGEh3b7cH2avU1snyjGbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
	b=d4dhxlj+YUTHMGmh60a6CSAosRhfGc25mis9BSLzmi6agJIX8MdIyUMKyiOt7N0zXLdT
	 TupeX8vBo4VKIfaCNhg8w9hcrIOyXYK6vYxoUAqgDuoFIyf+I/emtPqT9XeBTwhDFIO9J
	 sQ2mH/HcYxK34TP0oIdVzBKKimuxitPRUYAi6S3R111j/5jUFAK2+IK27RBdhYDcqh/KY
	 BALLn3TWeEnzhbJZoAmq5qeQvQafxnu4dcGi5HtNul01rW1nJAqDH0scy1uPkEjaDUK4a
	 CPliL6EZBJ20XzVFEcAEkSHI9/srC8i9Zy2hilwesKyQABkjTBBSBmyTdP2+Fzh95hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+8kbYvy;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924C5606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 22:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F+8kbYvy
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db2122e74dso1824176137.1
        for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 14:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721031; x=1798325831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
        b=F+8kbYvyIDxrtnXrbRKW7cwhOPpeH1LamlPu5epNqsZI+x7MFpsp5iJwGc9Ci+occD
         bzX9KrG9pMp3X/CTssPKv6wl9c/QLDTi2mJYDHNyJn9t8dKO+gg4FSfDcgmoxz91l3Wq
         BX0pMHc+s4jCxc/FYRs8zPf6MbtYKj1Bi2/yUIPaGs4kuaJILv0xlvnHoFKQ/FPNzbmr
         aGpzIZUUddQ0pVIvcdK6fof2U4q2qyXfCmseaoT79sFyWJs9pIECqA5Of1033blV638D
         qZX7tP/JpCC5G3nZP3G5FNHFTFUfCnEo+qElKOfdCGTBm/L0VIl7LmJkSNGnULk1HsO3
         Z08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721031; x=1798325831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6ex/vABF5x42GzCPTwT03SUFi3TIBLX6yypDrNPgvQ=;
        b=wOPnWwZqIaATOSe5NZOmGzFmKbn0p/ATZxenNjyEEBM3NEY2gM+QRVbHNfWAyLbzlH
         2EaqHiYBJwgT2ChrJUqgEn73fRcBXA7uaQbbzt0BMF/c7Ci74XTnEMiGZ6W8yW6oNVQ7
         v+iW2DPULkaV79V8r0R+bpLB/DSvwpEfuTsBI0RX37+3VX906akLOVp6Ye5s6IAQIctA
         AN8iMQGDlQCjI82QF7r3/DIbO5/Xl69moVNs9+XTWGBFbI2C/MTnMd/6aGVYe+zQ9qPv
         RZZwgH7HfkgxN7v5+feN49YWmWkMKmmUwmZgDT1plWE+i0mZW81EL/UiDlujvvHe5FHi
         fE9g==
X-Gm-Message-State: AB4q+uEVx7u7KdRAjmEEkDD4Zs5IxXcij37ovmZV1lzmzzKQd9+tz5Vb
	DQP3gz/y7pEPSdcR1+iw3JsUnvrT8d9DqgvEGpV4a6wm+RH3vUS1OBY7
X-Gm-Gg: AZFdTZe/TmvW81m0KH9jq3LMKEBuUY/i92nwL7LeiYJnyDNtxPHM/5Va2G3DAaeETrn
	04g8e5PYnQ41GyKGKJ9ohWnq3RWYbsGJf4FAtmJyQjyih1A//6fnaq1TYUtzaVIXJzJizz1yuaw
	xAwWt6vgPC/OCLw7cDpzK7ZL8HMpgg1tBEr0N34NmTzq+2IdrQ34VgThAOytlGFPpbH3vUVXgpA
	/CLmI82LtqFaG4wFpYMzZEBfXmSr9944Am+V27POA99WVYf3eGCn+iF4p6bWuBu1+keaSj7fo+u
	fed1Oi7Vt+DOoncBhIwxGtPWCGEquQOMgDq6xPsulqys7uhKwHDazFcM+hk8sXl5LKmUznzw/XL
	Fl8hijZjOiGqNISg/p41BmMZK2wKMG6NvQU4DCGc0i5DoTr9GWXPI9ugoVN4jkn0pBy4ET3glHI
	iWV9CUJz41LYCbAtQABB4pommV72DwLabmU+5fdiUVj5WFBlqo2o16KF7T3DK19xfXDiS97Ek6J
	/kdDCYeeyb3au8CxhcbiE5svpIUCtLRJ5MbR2OpSIDWwiW2r00qB/woHDgy2q+oxQtSKmA/iLVi
	pGJDaU0ilrb4wVSyYcna2/DPMwWsu/iBSzZKF8JMIWibS3UjH5zjRLygE3/ByFp0kll5sT8qbf8
	PRn6CzT7xY+/D9nbIHG+8zoz2j8Eil2tznC5UUs7b31luG0GoOOIq5aUh0bs2p7fDsoXl+wcenX
	swQ6BL6sP12NuM3+aelEl4O8U=
X-Received: by 2002:a05:6102:865a:10b0:7dd:9943:5974 with SMTP id ada2fe7eead31-7dd994359ddmr332399137.18.1797721031496;
        Sat, 19 Dec 2026 14:57:11 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm821712137.3.2026.12.19.14.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:11 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] scsi: be2iscsi: fix NULL dereference and DMA leak in beiscsi_alloc_mem()
Date: Sat, 19 Dec 2026 22:56:46 +0000
Message-ID: <20261219225647.31479-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In beiscsi_alloc_mem(), if dma_alloc_coherent() fails after at least one
chunk has been allocated (j >= 1) or if kmalloc_objs() for
mem_descr->mem_array fails, execution jumps to free_mem while
mem_descr->mem_array is still NULL (the newly allocated chunks are only
recorded in mem_arr_orig). The error handler then dereferences
mem_descr->mem_array[j - 1], causing a NULL pointer dereference.

In addition, the unwind loop 'while ((i) || (j))' exits once i is
decremented from 1 to 0 with j == 0, leaking the DMA buffers and
mem_array of phba->init_mem[0].

Fix the error path by first freeing any chunks recorded in mem_arr_orig
for the current entry, and then walking backwards through phba->init_mem
from i - 1 down to 0 to free all previously allocated DMA buffers and
mem_array allocations (skipping entries whose mem_array is NULL). Also
cast the stored bus address to dma_addr_t rather than unsigned long.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -2555,22 +2555,26 @@
 	kfree(mem_arr_orig);
 	return 0;
 free_mem:
-	mem_descr->num_elements = j;
-	while ((i) || (j)) {
+	while (j > 0) {
+		j--;
+		dma_free_coherent(&phba->pcidev->dev,
+				  mem_arr_orig[j].size,
+				  mem_arr_orig[j].virtual_address,
+				  (dma_addr_t)mem_arr_orig[j].bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr = &phba->init_mem[i];
+		mem_arr = mem_descr->mem_array;
+		if (!mem_arr)
+			continue;
 		for (j = mem_descr->num_elements; j > 0; j--) {
 			dma_free_coherent(&phba->pcidev->dev,
-					    mem_descr->mem_array[j - 1].size,
-					    mem_descr->mem_array[j - 1].
-					    virtual_address,
-					    (unsigned long)mem_descr->
-					    mem_array[j - 1].
-					    bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
-		}
+					  mem_arr[j - 1].size,
+					  mem_arr[j - 1].virtual_address,
+					  (dma_addr_t)mem_arr[j - 1].bus_address.u.a64.address);
+		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);
-- 
2.43.0
