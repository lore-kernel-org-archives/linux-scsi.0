Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456726;
	b=jqn+GXwAEMw+s9Igi23iar3iPEJ1K+rRCFJf8fbjFgnQzdCHKsmtLAaz6+QKtWORVu31
	 5PpXFvOgV7R2u/+W9koGfM8qxjAj9FPelkuDAc9pfoiHke+O3Tq4qdSOmasZSy+INDNJZ
	 NwTMv8SrgaeM4MJ5qaevdEo+2EI5IU4+6YmG1F5scUdBTPeVnfUmhwcYvFjrQDudFLNjf
	 HUbKKEZ44f9q8EJa/G81RhOcfjc9mW7Z1sY4/6/Xt6qTKhHu/uOLcHn7lXx1zPXFCRWQK
	 Jp3URQKQyy3a9fdiKY+k0OkRAR7pgL83d8YqpKnQnlKUqv1znqboMEOaY6ogFcuZtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456726;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uJoRdcAzKr811hf/dPMBJHL1UYcRxKq4WF2hbkjpw/4=;
	b=5hob5HtevRl+NDIuEiWHwP87BO6h4y1KqYCpLUTbD4KvgiXsyukQV4ZitVLDuLZMToBi
	 R2tKYAoi1DKdf1CaNFRmXBFLeog7Z2tF/DfagHZGedfcFqgKzlJVf5L538cDQZuUQ0in5
	 yuScmsIbKU0gvi2X1ArsD/V30Hh2ysBknz6tzfl6GdATh3lIclAC9AUZlhu/jo7RyQI1y
	 s7gi2TCKAzfkGhcglJ27+6h/qGPUVyp5DAA5IhMgTHwEvoaAG+AJK+KvhV5xIwgc4hTKj
	 uoqPFoyPmxWenKssO3GoY7khseZSr8KVRaviqJ0nxQe7OVkls8Y0rHKyQdgI4PCOisQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kbkkx3M0;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A1E606A322;
	Sat,  5 Dec 2026 07:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kbkkx3M0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uJ
	oRdcAzKr811hf/dPMBJHL1UYcRxKq4WF2hbkjpw/4=; b=kbkkx3M0dEOwl0meXF
	2Gn6z3SlcCaukXB9ojgTjKheXaWjdYOBlfiEFEZnUw6jJansYG6m+AEiPaHvbTVm
	8qUfAP0WQiDxf+RWM37+M5nSbZ2Ea8prItj/2Ca7i1wfgc1Iwu5wHn4YA+id2cGE
	3rmZzCq8KAaBmkfhgU1FYxGHQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnT0n6wBNrs7LfMg--.7662S2;
	Sat, 05 Dec 2026 15:44:58 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Justin Tee <justin.tee@broadcom.com>,
	Paul Ely <paul.ely@broadcom.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: lpfc: avoid post-loop iterator use in lpfc_sli_process_unsol_iocb()
Date: Sat,  5 Dec 2026 15:44:57 +0800
Message-ID: <20261205074457.84293-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wDnT0n6wBNrs7LfMg--.7662S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zryktw4ftw4fWr48AF4ktFb_yoW8Gw13pF
	Z3G3W7Cwn7AF4SyF4fKr45u39IyayxAFWakFy2ya4a9F4kJFZIyrW3tr93ZF98AF4FqFyr
	t392gr98W347GrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMD7-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hoOXmsTwPqw+QAA3v

In lpfc_sli_process_unsol_iocb(), if list_for_each_entry() does not find
a matching XRI on pring->iocb_continue_saveq, iocbq points to a type-
confused container_of() address derived from the list head. When
saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP, the code still executes
list_del_init(&iocbq->clist) and assigns saveq = iocbq, corrupting the
list head and dereferencing invalid memory.

Set iocbq = saveq when !found so the final-response branch unlinks and
processes saveq itself.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 9c2face68782 ("[SCSI] lpfc 8.2.4 : Fix Unsolicited Data items")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/scsi/lpfc/lpfc_sli.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
index 9173263c8..8bf28619d 100644
--- a/drivers/scsi/lpfc/lpfc_sli.c
+++ b/drivers/scsi/lpfc/lpfc_sli.c
@@ -3566,9 +3566,11 @@ lpfc_sli_process_unsol_iocb(struct lpfc_hba *phba, struct lpfc_sli_ring *pring,
 				break;
 			}
 		}
-		if (!found)
+		if (!found) {
 			list_add_tail(&saveq->clist,
 				      &pring->iocb_continue_saveq);
+			iocbq = saveq;
+		}
 
 		if (saveq->iocb.ulpStatus != IOSTAT_INTERMED_RSP) {
 			list_del_init(&iocbq->clist);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

