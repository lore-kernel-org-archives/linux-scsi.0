Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231716;
	b=KCbgyfIzcoupSwll1+gcBUieR5UnX7lG7iA3ifqfuCjQgl4DZ/GXYqDtqw4P032JJpSW
	 hSAjo/tyiyW3CUOQ44SnGUU66Q/TyaP52wtxn2/Wvrh2KUMp0WEVDm/HYDWmF7671pzu8
	 HeanUhRjvjxru84aL/+MZnteo37K025cOFzOHWtljgcvXr2gDOxYAU4sOGx/srPfZ49hK
	 2ohy8eIfXhx30g6rywnuutfg6pdttUjEKQ1HZHEMjiT1tlARif9gRLnmW9smZbBukGcGE
	 PzGC+AtycFw0TlEZDAtU4wNGl2+IqCA2t+91LveVlK/G+HuqvGsz2L2qvN1Tz8iRc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231716;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WWUXplV4ij71PlVA77B8UwVCqsPC0oANiuZyCRNSsl0=;
	b=YOHEb9ErkCY6TEFiyuGAD7puTguUSb3yx+d9pCVfz4xBjZPB2G+83iKCCGXPfx327CIv
	 0Q6FWtcFDp6ZH+KD6hlmNMHwUvBOd0VXQz438+18+ca3eFHo6Ql4HMaJoOfD7GnR9qxef
	 TtYNpxYLeZL/PBw42a3JHEB6TKrdoA7pXI94Pr72tr2iW+lVoT2qFyzV8rS20S+TprSx/
	 +Ifk83Ip72QTUy583uK8gIMTVx2Mc7yhFhgsVusDZOKiGJvfgAADyCSuCYrIv3tPR5wEU
	 xdK+2VLDaoGmRkMR33nSD3rFqd7xELBhgPRRJiGLDBFBIMcFqH0Nl8EjIbXFMTlgwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52BC1606A330;
	Mon, 14 Dec 2026 07:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BC1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=WWUXplV4ij
	71PlVA77B8UwVCqsPC0oANiuZyCRNSsl0=; b=JQKhhD2pSBHynhrNSCZjPjxRYQ
	927q1fuXo4udD5ALNAqe75xs3Qc+6i1/bCuGWkQUC//eUIEyBpqWE+9wZ0GvtcMB
	b4ag1lrBq4/YihFbM2mlb6hRS3lPvWDtlYPTF5yF36hsdt0NbrHEbfhdd5zLAQ4/
	95jpLTg5XSUF1937U=
Received: from q.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkDmCZBDlB9rrUA+AA--.47837S3;
	Mon, 14 Dec 2026 15:01:44 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] scsi: mvsas: Only unmap memory resources for the extra BAR
Date: Mon, 14 Dec 2026 15:01:19 +0800
Message-Id: <20261214070122.51492-2-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkDmCZBDlB9rrUA+AA--.47837S3
X-Coremail-Antispam: 1UD129KBjvJXoW7CF1fZw15uFWkXr1ktryftFb_yoW8uryxpF
	WfWa4UCrZrtFyqgw4DGa4jgF15Ka4vkrZ0kFWfu3sxZFnrZFy2yr1xKFWDAas0yw1ktr15
	tFn8tFyUuFWUta7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmC14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r
	106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AK
	xVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7
	xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_
	Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUIJPiUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUFCWsdXoAAiAADsr

mvs_ioremap() maps a memory resource for regs_ex, but stores the raw port
address when the extra BAR is an I/O resource. The 64xx removal path
unconditionally passes that address to iounmap(), which warns about the
invalid mapping. The main-BAR validation failure path has the same issue.

Only unmap regs_ex when the extra BAR is a memory resource. Keep the
existing port access convention and the 94xx offset aliases unchanged.

Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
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

