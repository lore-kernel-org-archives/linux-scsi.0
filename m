Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580820;
	b=LRDRK4MSz+tazJs9nwohtFctqwf8ET0LMOtLU98VuFfg6IKbceEdKC2kW9Iq4pMcSZsv
	 Q9/uz+pIz08QrtGVUo7XSVd3L40+yWR3jArH3hJBLGE6lIVeN750RIkGT2NhH+F2IqhE6
	 1JoyHLmAvbOyxubtOqOR9L59M6LPBVwZvNH4gf8w3hQK9tLIslNx783+Y9zBQRy+ZPnrl
	 44JkKEyTfzmbd+LHRjL5SVDdBlF06DjE3UbVtFhMDmXx0XoxjP7HYFKfUjKZ5yb7PkEE0
	 T/ABjzlxUT7WhzUD7IJtmC/EvxseWrFuWHyslJU63MO1buNoVaaniE/2JJO5/58d9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580820;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ShEJtiFcls3O5U10nEd7h/Iyb2+ezVa99H6md+jleVk=;
	b=ZQOd/UNJxd6/js0Qh9XWGUrTaREDipeL4xkLJaxmmpPtoh0M7rLV7++x7vyG/VUcCDCu
	 9oS9XixyUmk/4RGPnRBH+gSB/zntUmcCZqA3JJjR80mqkpkB91/ITJUD6dncXa/bTfbKU
	 9nNoVojgKfapYJgmLAwmJKcxGnRpAG5t3TIouA1pBco4VR2Sl79MYpjqSrurfdjh5cN+O
	 Sz5RUhM4Pljqmf5fFEAbJyL/rl9xIy1PEiLjpmJ0XN734hhtYs/ORoNiBMKObqf6dOVmd
	 SCPnNqCN1ijj52JRgdTzrbPbQGB2bUlIste05KdD2FVwQfTS/J2/ZenSaX/8YMDicCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4A51606A33F;
	Fri, 18 Dec 2026 08:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A51606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=ShEJtiFcls3O5U10nEd7h/Iyb2+ezVa99H6md+jleVk=;
	b=nEl/CesmscMJYFFv6zVwibV8Q6OVq4ybImCzmQP4rBSRe/Wo7MFfoifvJWpJXR
	rZ5SpjYj702SHTy5GpcMrvrB+UREeWujuZPwjjtQBuEhTPFkczexOq4PGBS1YN0U
	MJpPVhJ40AsSTkd1D/q6kMdxw6pe5QsJoAabAn30NpiU4=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBGTTIJ6CRrmBwJAA--.16901S2;
	Fri, 18 Dec 2026 16:00:09 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
    "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] scsi: arcmsr: Bound virtual target INQUIRY response copies
Message-ID: <179758078377.15012.16508396554904449643@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 15:59:43 +0800
X-CM-TRANSID:BLQMCkBGTTIJ6CRrmBwJAA--.16901S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFW8Xr45WrW3Zw4xCw1UGFg_yoW8uryrpF
	Zaq39akr4qya1jkw47uFWSgFy5Aas2gFy29a17t34kury5JrZ5WryUtr47XFy5t3s3X3W0
	qr4UtF1UWF1Dt3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU1GYLDUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQULCWsj9gGAgQAAs4
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

The virtual target INQUIRY path directly maps the first scatterlist
entry and copies the complete response without respecting the command
buffer size. It also assumes that an entry is present.

Use the SCSI scatterlist copy helper to honor the available buffer and
set the residual from the number of bytes copied. Initialize the response
so all bytes passed to the helper are defined.

The data-buffer accessor conversion made the virtual INQUIRY path
unconditionally map the first scatterlist entry.

Fixes: deff2627cda9 ("[SCSI] arcmsr: convert to use the data buffer accessors")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/scsi/arcmsr/arcmsr_hba.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/scsi/arcmsr/arcmsr_hba.c b/drivers/scsi/arcmsr/arcmsr_hba.c
index 8aa948f06cacf124c390866501facea5d5b33d83..3f75e28b64d131608c3f067f8d8510a0cea7659b 100644
--- a/drivers/scsi/arcmsr/arcmsr_hba.c
+++ b/drivers/scsi/arcmsr/arcmsr_hba.c
@@ -3268,9 +3268,8 @@ static void arcmsr_handle_virtual_command(struct AdapterControlBlock *acb,
 {
 	switch (cmd->cmnd[0]) {
 	case INQUIRY: {
-		unsigned char inqdata[36];
-		char *buffer;
-		struct scatterlist *sg;
+		unsigned char inqdata[36] = { 0 };
+		unsigned int copied;
 
 		if (cmd->device->lun) {
 			cmd->result = (DID_TIME_OUT << 16);
@@ -3291,12 +3290,9 @@ static void arcmsr_handle_virtual_command(struct AdapterControlBlock *acb,
 		/* Product Identification */
 		memcpy(&inqdata[32], "R001", 4); /* Product Revision */
 
-		sg = scsi_sglist(cmd);
-		buffer = kmap_atomic(sg_page(sg)) + sg->offset;
-
-		memcpy(buffer, inqdata, sizeof(inqdata));
-		sg = scsi_sglist(cmd);
-		kunmap_atomic(buffer - sg->offset);
+		copied = scsi_sg_copy_from_buffer(cmd, inqdata,
+						  sizeof(inqdata));
+		scsi_set_resid(cmd, scsi_bufflen(cmd) - copied);
 
 		scsi_done(cmd);
 	}
-- 
2.34.1

