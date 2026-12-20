Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769230;
	b=Rggf1Hev1rsWlxxET1WeOHOkutpwBjmEyX4cDzOE58xWyYGnCPasSvLEx68u13IiHbMI
	 amQDzxWnuFEY69+q8szoHtrqjBlCTeOJexzPG5cYGq28gjhUXB/n/uMxWr9F1PEj1Sj31
	 aH3WRHhQ2FsQHD5CZK0xDW+ike26RzQJOAHEtSOU0U45KkwCtUdZM1ctNmfsmboAwbly9
	 U3LkWb784OAJjhSsIG4ksdX/owWsOIQPb5oPi4oksjO0b/OfZbE72e5iLxL9b0NabCzp9
	 dK8rbUHBQtOk5DJemCSFINUtB06Jhss27XvQ07CS2YywchYS7OFJ0vbGFbS+RtnEO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
	b=PQ3oBIDAEyjPl30YPLPdrknkdVqu2sxnRl+Tj3Em+z3OQzw1WnS3gesD/7mbXzUgcJ+l
	 f+7cBLlNCTB0HfBASOnmpo+p5uvi4Cf8kbmakfY2f6GuUscBZRstcJLqTyJhTNqgofIg1
	 PktXX7rsS8V6GP1u1IkXmnhNxTy67up0hqYuuyBeQvClmifBZNqSpu6cHatiJDoG6WjKO
	 tsypeFE8MnxKWOc6Tr1swMvmI0itlqbVif/YjYONS0DBEwOCrPj9Y3Omdq7ZanyTuu7tQ
	 7T980YY1H5MAvf5aeyPigQQsIjnAtSuIja3Vum+vI7n8w60cp08wGtTjsR6+oJdKL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKxkCH8U;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDCB606A325
	for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 12:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDCB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKxkCH8U
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so608348241.3
        for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 04:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769229; x=1798374029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
        b=mKxkCH8UYknQEM5xbWi9mPWB/IoIjvkiFL3GJ4T2haPS8E4WSC+c30bzhY5zk3T2t+
         ri2IqFS+PTjJabKDWHqKxXP8A+KG4uMNx4vTCxnQJduoljr4Bck/GCKcdVI6jxYaam+y
         TCdQqdtU2mKLMVuVDdk6wfijohzrG+S3mFfkrl4s4gW3ejyK2oWaPCMmpnOIvzwppmcM
         0Az8t4FWW8cURmoE+OCcxEIlQkPk+MYu4iN+eIhqpDwz3RooECG3qPE4mjWtZdbkxh0Z
         0BobYS7MQ5m1J+24DFScQ2YIkP6u0VUGXcmwoypYfW9zSbywY2mwjGl7o39ydC3FjeNU
         jmkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769229; x=1798374029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk1Kt150dj2rGhPV5sqd2NeVxsfy3bR7x7vgQyGmOAQ=;
        b=GIYLnyzunUZWeenpeGxTZ4D8zRMC6m/PbemjU3oYJnNBh2kMb7o/dMbPqcdAbmuljG
         DM1eNnFuplf2Bb/U4InPoFelVcczhjU1ZBsdgLcsl33/w7FE/NpYn40XGYI4kqgtXliH
         6Mb75PKtOaz10Qt/AGudOVBH+NPwUUWY0eB2YIG4YtfkizxA4Ln0JZUvwEhRbMpxxc0D
         54qSMu6XJvyMo+PFqDu4HBhKMVc1iYAhk+RdunWYbC3ECk1nkUlR3dTmHSIR/H6DcOg1
         Sh5EF8JBRf2JN7uruaIR7Fxy13tSJrSTuGYy05lCVIUf5moHQkRWx/JgVYsiX3tKs707
         yvKQ==
X-Gm-Message-State: AB4q+uGfuKFrL31d9SpY+l+jweLDDNrCDJDpbqqvXhaesW3asKEi3Veh
	dJy+s2kuywPRqzr7L7d2A4zTB/Y0Ll9xZY4LDlpW9kYO8f7x9ob4TIUl
X-Gm-Gg: AZFdTZeO3O+CnKYk9UPLitsB9QW18lhYKCl+j3HRigDtxPhx2BsjcteFMIPAWrdwKvX
	OnD99IOETYhm5JQhHEjZWZfWGoKYwtH7GXCtaM1Kxz0HJw4T6xl91tQ9FOB57so14mn9RwUFgEq
	StQPoGjbyu+iCiwIfVZxlhy0RkHUr+w1wEtzy05UXYaschKmx5RyOEwTd5Ta3UFBVhI0CikUaw2
	l+tGlSK/9ViM/xXLK3q6L4g71x0NbLOHrgvdpSQVstOwi3I9B2VKFqBMEpyVb5jo43U87cYSvvo
	dbm34zZ6cxrKlmH9MikvrUk0fzqui61YJhjht54+YgO5HeeSNgVdENS6L/SmQEy6gigbyA7BurJ
	0hg/TZPi9VJGAEey2/s5i62YkRRJC/DHAO3em+xJi3gXNyF7UZ/PdEdndpTeaOQ5niKKPJUYDM9
	9CxFyV0W62bUUBjwX1bJkDOMKL+u8TAnHxZ8U7XyUhkv0gTbmeK8n0ZBCTKNyo5Mzq7lrJqTGum
	nLtKfBy21vjYXoWV0xRr/CI7mc5koTIhLVKe36BtWnS1O3amdpbwoqeJoHG+529ZXKPIVoNBose
	aDHI4ibKPnpN/z80vltlrWIPBBynrsFQQr/6Gs2AzfrCLdaR73VB2VLp5L7p4Ykgj6mez8ta/+c
	eA9csJdlFcSEKc+Avw5IwCKpcCv92I/3YLV+M9CNl9HaVJ4zW/GVOlfeoMn1LNmc9VHLNLRf640
	8AhjGtuz3iTBQEkBKJArfgVw==
X-Received: by 2002:a05:6102:3f56:b0:7a7:198a:c2c6 with SMTP id ada2fe7eead31-7dd930cd427mr722754137.36.1797769229025;
        Sun, 20 Dec 2026 04:20:29 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35924796csm1044460241.7.2026.12.20.04.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:20:28 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: ketan.mukadam@broadcom.com,
	James.Bottomley@hansenpartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] scsi: be2iscsi: fix NULL dereference and DMA leak in beiscsi_alloc_mem()
Date: Sun, 20 Dec 2026 12:20:14 +0000
Message-ID: <20261220122014.3971-1-davemadmaxxx@gmail.com>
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

Fixes: 6733b39a1301 ("[SCSI] be2iscsi: add 10Gbps iSCSI - BladeEngine 2 driver")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/scsi/be2iscsi/be_main.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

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
+				 mem_arr_orig[j].size,
+				 mem_arr_orig[j].virtual_address,
+				 (dma_addr_t)mem_arr_orig[j].bus_address.u.a64.address);
+	}
+	while (i > 0) {
+		i--;
+		mem_descr = &phba->init_mem[i];
+		mem_arr = mem_descr->mem_array;
+		if (!mem_arr)
+			continue;
 		for (j = mem_descr->num_elements; j > 0; j--) {
 			dma_free_coherent(&phba->pcidev->dev,
-					 mem_descr->mem_array[j - 1].size,
-					 mem_descr->mem_array[j - 1].
-					 virtual_address,
-					 (unsigned long)mem_descr->
-					 mem_array[j - 1].
-					 bus_address.u.a64.address);
-		}
-		if (i) {
-			i--;
-			kfree(mem_descr->mem_array);
-			mem_descr--;
-		}
+					 mem_arr[j - 1].size,
+					 mem_arr[j - 1].virtual_address,
+					 (dma_addr_t)mem_arr[j - 1].bus_address.u.a64.address);
+		}
+		kfree(mem_descr->mem_array);
 	}
 	kfree(mem_arr_orig);
 	kfree(phba->init_mem);
-- 
2.43.0
