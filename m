Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334446;
	b=T3Q3lxZJ3Kon9QFG2/C952ZbcA4UeadjGcbZSm8KXD0kA/dMJm/+dmGLAiGTJ49wYrQh
	 uKoT7mXAYm2VOpUlWXl4sVIK0CnbJ2bA71DQ7Uw+kdzxyZN7I0Y7o6gFtHlGRpUrUtyng
	 pzPzF/BjfCKXBCvij3vGQTmr2HaEcrqAdMWJciG57gKK405TQ2RsJH3vG7lpZPdkQYrxH
	 SQzWlHln8spckV8oAoJq/4SqUMcNv6DJk54enrnYsV55vy2TZ4ckmuZKo875p2yaDXF3x
	 GqLzgYPakq1u0PjZ9/hzOGqU4+4UTSnX1h4Rv44aY3QRkQ2G9oDgsXQaqeWOSL/q4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334446;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jELX6055cjNpwRHr8lyZilZb/5LbEPLR2BX+PEbJ3KE=;
	b=ty1I2Y41OHPmHo2DwegnUF2lwsNts/zSh8v+3RTP4KKnHxZfgHty2gVtKEGQJEVi7Etk
	 zZEKFRhqSigc1btfz12qSXwegbm48i4vmpaeYJdAk3m6sU+FzIl1tWhhXq4XoeHt5EyYQ
	 58HOz/RAN6FfFxtXABwY12wOa2MQubpR5ScTrPRdbBq4antth27Bdz7uvgyqKCBiFNqS9
	 X41Bqw1i9L/4pOstHp1gxJ0fJJG9jk3zwuGHNjIsKiZxOk3AiWBJpxxjdstt+xWaM2Jpi
	 1PauwmeVflYD1bVoFyfsns4LphNSFR7WfZO6eliQg06eizQfo5adbCIOH/0fjXA6T8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ECC8606A31D;
	Tue, 15 Dec 2026 11:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=jELX6055cj
	NpwRHr8lyZilZb/5LbEPLR2BX+PEbJ3KE=; b=kAr6Sp5asgiXn2acHjBtxCCI0J
	yfWyVCQ8U+yxi/Sf1/5YHs+ZXA0EoeAgZqXgZGuaELebJ4RSJGZYuxgYODXGAHK4
	6wJrRUA6fRNrVvIhZqQPSfMZ5Ppy6rhbRbYgowaEYynGhgoqPuKadPiUvgZMyyjO
	TpDvCTg6jlBiuP3To=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAmT5WcJSFrb+dNAA--.60225S2;
	Tue, 15 Dec 2026 19:33:56 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH v2] scsi: mvsas: Only unmap memory resources for the extra BAR
Date: Tue, 15 Dec 2026 19:33:47 +0800
Message-Id: <20261215113347.91552-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAmT5WcJSFrb+dNAA--.60225S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CF1fZw15uFWkXr1ktryftFb_yoW8KFy5pF
	WfJa4DCrZrtFyjgw4DCa4jgF15Ka4vkrZ0kF4fW3s3ZFnrZFy3A34xKFWDCF90yw1ktr15
	tFn8tF1UuFWUta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9K14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gw4l42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUnHq2DUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUICWsgAYCZKAABs-

mvs_ioremap() maps a memory resource for regs_ex, but stores the raw port
address when the extra BAR is an I/O resource. The 64xx removal path
unconditionally passes that address to iounmap(), which warns about the
invalid mapping. The main-BAR validation failure path has the same issue.

Only unmap regs_ex when the extra BAR is a memory resource. Keep the
existing port access convention and the 94xx offset aliases unchanged.

Fixes: 20b09c2992fe ("[SCSI] mvsas: add support for 94xx; layout change; bug fixes")
Fixes: 0a66ac17abf2 ("mvsas: always iounmap resources")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
Changes in v2:
- Add Fixes tags for the 64xx removal and main BAR error paths.
- Cc stable@vger.kernel.org.

 drivers/scsi/mvsas/mv_64xx.c | 3 ++-
 drivers/scsi/mvsas/mv_init.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mvsas/mv_64xx.c b/drivers/scsi/mvsas/mv_64xx.c
index 1f2b61de8c6326624fda0e4bdded4f77f5c4ae0b..b382568c43822ad8576589dbefda5921ab465b4f 100644
--- a/drivers/scsi/mvsas/mv_64xx.c
+++ b/drivers/scsi/mvsas/mv_64xx.c
@@ -414,7 +414,8 @@ static int mvs_64xx_ioremap(struct mvs_info *mvi)
 static void mvs_64xx_iounmap(struct mvs_info *mvi)
 {
 	mvs_iounmap(mvi->regs);
-	mvs_iounmap(mvi->regs_ex);
+	if (pci_resource_flags(mvi->pdev, 2) & IORESOURCE_MEM)
+		mvs_iounmap(mvi->regs_ex);
 }
 
 static void mvs_64xx_interrupt_enable(struct mvs_info *mvi)
diff --git a/drivers/scsi/mvsas/mv_init.c b/drivers/scsi/mvsas/mv_init.c
index 5abc17a2e26109d2f0a5be17fe28259198ffc2f0..e015e8aa4a5bff07fcd4ca1eafe1a9b25d0621f4 100644
--- a/drivers/scsi/mvsas/mv_init.c
+++ b/drivers/scsi/mvsas/mv_init.c
@@ -299,7 +299,8 @@ int mvs_ioremap(struct mvs_info *mvi, int bar, int bar_ex)
 	res_start = pci_resource_start(pdev, bar);
 	res_len = pci_resource_len(pdev, bar);
 	if (!res_start || !res_len) {
-		iounmap(mvi->regs_ex);
+		if (res_flag_ex & IORESOURCE_MEM)
+			iounmap(mvi->regs_ex);
 		mvi->regs_ex = NULL;
 		goto err_out;
 	}
-- 
2.34.1

