Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784809;
	b=iIJ0O65eCZffEYWd8qQTKsQ66UJ//gK+fEbDvjShBstD8+fksv6L+JZR5pcmh1gYLVQw
	 ejswY3yoey70vOKMLDLMsqK30xo/CMD7nu+pIrfDlhWrDMj/1rOpMLJvaKXHA8ghE2HmS
	 r+l7RLQXgISWEHb+QpQiWzO2zRQ5hrrF+c5jqsLw/lbmBgJTOudW1aRiIyL5cgxb+akiC
	 7WVbFaMNvnMzl3GzJBv/oONWEec3Pd3UQ9Lky/ZG6lkIyMQg64La4o466tKSfUSOHJSzX
	 DbgNKT/+a7Lsei2tKhG1SsFrn5KdDjx6kok29iHamudyRgfPWgbH2QJtticyEudHIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784809;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3NWM6FtzL/8Dv29tpyXtX/626st0rDeoKT/jpfHlLiQ=;
	b=giRcu1tsHwEeJDiKoZnxCAF0CtMM4u/zwuZG5oxChu/JiEoUUfEc0+p9Y2DwIjfXK3hP
	 F9+d3KA/eazaru6mgKxnt81KacJmDCQzz2Q/djSfX/K1pIRZyDBBvs4lSxyMR2NRvhi/v
	 3rfpnaBDdezHyDP/tWzwsLgkDuSG4CSOzFE8ddQtxXFb7Qlfqoc8YYOh947fn4N+MToXI
	 F5lnjHlEqQB6KLDXtD/G4qo6n1QSXPsTrO0xkwu0P5NGk+OSrOEElrsAbtNv4pX3sYu1z
	 mqEhK/lVAcWY1sS5ostA5Kt4q/aBw7NHCbBgD13xNE/oKSNhMXlqm5EtDo+sUa6rOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57D66606A320;
	Wed,  9 Dec 2026 02:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=3NWM6FtzL/
	8Dv29tpyXtX/626st0rDeoKT/jpfHlLiQ=; b=uhS6nkhy37bkq6Wr21Q1n1jQBZ
	wLiiLVzELyJHFPcAyLAhGXQyTZqs/kOjMsll00IqiMH0Fm7PjetksC9NoUpfn81X
	Yp3VM5O69hjFFLEyVzGA6xWVhX359xbXZnZvLNIgmj2R4lHBVP72J6iytqF5IX+C
	Iz4qKGwL5MkuQXsKw=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmSpBowhhrIPIQAA--.11799S5;
	Wed, 09 Dec 2026 10:53:14 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	Ching Huang <ching2048@areca.com.tw>
Subject: [PATCH] scsi: arcmsr: Reject empty scatterlists before mapping messages
Date: Wed,  9 Dec 2026 10:52:22 +0800
Message-Id: <20261209025223.3453-4-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BbQMCkAmSpBowhhrIPIQAA--.11799S5
X-Coremail-Antispam: 1UD129KBjvJXoW7CryxJr13Cr1rXF1rJF13Arb_yoW8Aw47pF
	ZIga42yFWqqFWjkr4q9ryxtFy5uasagry7ua4jyw1ruryfXFZ3CryYgF4jqFy5JrZ7A34f
	tF4DtFy7Ga4UtwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPmb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
	kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2
	z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I
	0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I
	3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxV
	WUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aV
	AFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZE
	Xa7IU82Q6JUUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUCCWsYGl9TEgACs5

READ_BUFFER and WRITE_BUFFER requests to the virtual target are handled
by arcmsr_iop_message_xfer(). A request without a data buffer has no SG
entries, but the function dereferences scsi_sglist(cmd) to map its first
page before checking the entry count. This causes a NULL pointer
dereference for a zero-length request.

Require exactly one SG entry before accessing the scatterlist. This also
rejects unsupported multi-entry requests before mapping a buffer, while
keeping the existing message failure result.

Fixes: deff2627cda9 ("[SCSI] arcmsr: convert to use the data buffer accessors")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/scsi/arcmsr/arcmsr_hba.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/arcmsr/arcmsr_hba.c b/drivers/scsi/arcmsr/arcmsr_hba.c
index 8aa948f06cacf124c390866501facea5d5b33d83..ec8aa0749504334fc9065e42bcde38c6ccb706fb 100644
--- a/drivers/scsi/arcmsr/arcmsr_hba.c
+++ b/drivers/scsi/arcmsr/arcmsr_hba.c
@@ -3005,12 +3005,11 @@ static int arcmsr_iop_message_xfer(struct AdapterControlBlock *acb,
 	struct scatterlist *sg;
 
 	use_sg = scsi_sg_count(cmd);
+	if (use_sg != 1)
+		return ARCMSR_MESSAGE_FAIL;
+
 	sg = scsi_sglist(cmd);
 	buffer = kmap_atomic(sg_page(sg)) + sg->offset;
-	if (use_sg > 1) {
-		retvalue = ARCMSR_MESSAGE_FAIL;
-		goto message_out;
-	}
 	transfer_len += sg->length;
 	if (transfer_len > sizeof(struct CMD_MESSAGE_FIELD)) {
 		retvalue = ARCMSR_MESSAGE_FAIL;
-- 
2.34.1

