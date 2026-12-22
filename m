Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.229.205.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906719;
	b=h/GjglnG2xOC8nrYPeKCfLeoAykjUy7hjX0zJZDLOl1k9h47Ud5wdUfUh+xkzVJcGO+r
	 0Dx2dsWekaBPTnoqwa5QnOKFqdm6JyZOtmD+KsUfQEEgYLBbSEjsMX5dnG6OUj6Hja/fK
	 2ACSj9kCLFrUZz73mrx5Fj7Cg+yOTCYeH8cVwCzmCPPY39idBr3vB0QNDIkrTD0Nmbzj+
	 boClgKd21btmQQAaJCgDxyRkbNnWClOaiPyJzGI0FeLLhLwxyOzdb16FQMkmBMWkSUktg
	 LKegtnJE1n8xp01PPa01VA9VXCrFmePEUztPhOPX2D6DReeIBhgikCys8lNSDKEglGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906719;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=U+9q8UefgU0vXve50GQefOmjgPeC7o1CUQNKwuovBMA=;
	b=LbviAKNvX6RrE4OSkMcgD7zFnW0xGTu/oQPHAZnvxspZgakLmI48JGqF0Le4ASune9To
	 sq7EqCHLZF7b1+kXR4iBUZUg5dVTQnY0V3S6ReA1nkceBsBT/gKu3wrdpRzMk00Ju4WEG
	 Ktb3C+RAmM6sj/RLRYpzeOL2eUWsiweGYnwEvLY92D8zjE0SmhDsvsiNIhxM95IRN1Eye
	 YXP3kbntsDrdOmsosfLGM+v7SN3QijXCMW5mC0KzX6JYptvs7fOYb0Qkzqxagp6To5+4j
	 5e7xNX0TNsjUVe3y+nV7HgFfcVnAM0rCJbD6DTXqXvvtXR8UHTuAO1PkvqNAzYRq4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.229.205.26
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.229.205.26])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94166606A333;
	Tue, 22 Dec 2026 02:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94166606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=U+9q8UefgU
	0vXve50GQefOmjgPeC7o1CUQNKwuovBMA=; b=pQFjPOSxMTA3WbpMAghwzMz+5x
	3oPA9qN57rjeaiiusAxNCuKA3zBXpofrM2DSdtIKCBTjDQilRDTefgsrhldPx7IX
	6NHuxuB/ok8UcWKxAh2Lwx9uP3FtRESlWC3WIpYI7E+sIKsSxbMQyCO7KFiNo/UG
	IFHRVz/EnQDxWMw2I=
Received: from stu.xidian.edu.cn (unknown [113.200.174.124])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkCGzSAI4SlrwxMYAA--.10847S2;
	Tue, 22 Dec 2026 10:31:37 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>,
	Jason Yan <yanaijie@huawei.com>,
	linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH v3] scsi: libsas: Bound the host name copy in manufacturer information
Date: Tue, 22 Dec 2026 10:31:36 +0800
Message-Id: <20261222023136.22692-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkCGzSAI4SlrwxMYAA--.10847S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cry5Cw4UWw1rZr4DKr1UAwb_yoW8tFyDpF
	Z5CF42gayUtF4xGanrWw17Cas8Z3W8JFyUKayUCwnY9ryxJryqy3yvkF45AFn8t3Wxuryj
	yF4ktF1Yk3WrZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUo5l1DUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQUPBWspPAJGNgACsA

The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
from the SCSI host template name. If the name is shorter than the
vendor ID field, memcpy() can read past the end of the string, as
reported by KASAN.

Use memcpy_and_pad() with ASCII space (' ') padding so only the
available bytes of shost->hostt->name are read and any remaining bytes
in the left-aligned ASCII VENDOR IDENTIFICATION field are space-padded
per the SAS/SPL specification.

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v3:
- Space-pad unused bytes in the VENDOR IDENTIFICATION field with ' '
  using memcpy_and_pad() per the SAS/SPL specification, as pointed out
  by Martin K. Petersen. Dropped John Garry's Reviewed-by tag due to
  the change.

Changes in v2:
- Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
  instead of memcpy_and_pad(..., 0), as suggested by John Garry.

v2: https://lore.kernel.org/linux-scsi/179764674802.5948.15185438668387031531@stu.xidian.edu.cn/
v1: https://lore.kernel.org/linux-scsi/179758374445.5948.6748716032853142323@stu.xidian.edu.cn/

 drivers/scsi/libsas/sas_host_smp.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
index 2ecb85356..e71c5b633 100644
--- a/drivers/scsi/libsas/sas_host_smp.c
+++ b/drivers/scsi/libsas/sas_host_smp.c
@@ -267,8 +267,9 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
 
 	case SMP_REPORT_MANUF_INFO:
 		resp_data[2] = SMP_RESP_FUNC_ACC;
-		memcpy(resp_data + 12, shost->hostt->name,
-		       SAS_EXPANDER_VENDOR_ID_LEN);
+		memcpy_and_pad(resp_data + 12, SAS_EXPANDER_VENDOR_ID_LEN,
+			       shost->hostt->name, strlen(shost->hostt->name),
+			       ' ');
 		memcpy(resp_data + 20, "libsas virt phy",
 		       SAS_EXPANDER_PRODUCT_ID_LEN);
 		reslen = 64;
-- 
2.34.1

