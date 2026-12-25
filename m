Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166345;
	b=RDKDAYDtRqVWHiJ0u29Zf1YFUF6BfWtTIAgQZ4Cu/ocbf93PuKNvZMOkfXQ23ykai16q
	 0BO/YfEdc3EbOytzs8mHG3IdRw8xIKpuW2iBqX+Gv2YgL0DvriDCDkJfbqaO4sudPI8ml
	 vfy9M8rILwFUsee+x6yGtyeqkT1uKdGF3SFVdvVzcMDBGs5RpMeyiCjw1mU31SQCt+t2Y
	 9VLZYsXgKqH0GGyLbernUSzq9qCxM9DGpb4ba82dXAKXNof8lVX4OPP7p/O91u1B1KQIQ
	 0vcNy0vwgeZaYphbagos3k/7Dc8Abdx0FhLXmqPaC/KsiA4v01bXCMOQDzekXLUvp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166345;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=x2JrzX972q5HK6XyWyC7ljwsJYu2V3rWtvz53Q6Gw3o=;
	b=ENqNt6whXMIpuEhMuL6fJu3iukgjpy+nab7oYLMk3SYPi7y42jGZ6v8e1V/7CcSvYCLz
	 PQ9JUsOYeDUFGPRxKhV+qMm03okXxaGsKgkofQY4Uoq1HS+WmJxIUy/HvDxZiq4G9z5EQ
	 Ic1OFphKY1pfKvqTbbiXK3nWL5H1W7NxTXe6AygSu5VIqAekOK48XOUCx3xoCBKwuWU0c
	 Gt6w12xbOH0FNnE3UTCdTPYaijsUzvxU5BYaym99icfsXll+ff30ZDZJCTETcpru7hnkO
	 vQm/nc1CicOVdMlCKbnGiK7OjyxwWy4dGFgsQT5mjpSdvfJ/yJgfV/k0C9g2dESM18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2E10606A31A;
	Fri, 25 Dec 2026 02:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=x2JrzX972q
	5HK6XyWyC7ljwsJYu2V3rWtvz53Q6Gw3o=; b=odK93nUzhZToBeq09VGAkUXq9/
	/UZuuUvOOcVp/CT7eD2nAn3Xk+vjdoX3ToNbEDd0Ekd8IH2BcAbQvXAtIuvaNlhk
	li0GaDz3WDBsG5vShdCKJMKast4vF5zZRUOf/JnAvD16v03zHdQXR1lWC+TOlxq4
	oERaqib6I4DaIKpqg=
Received: from stu.xidian.edu.cn (unknown [113.200.174.124])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkB2_P4x1y1r0kU7AA--.38752S2;
	Fri, 25 Dec 2026 10:38:41 +0800 (CST)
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
Subject: [PATCH v4] scsi: libsas: Bound the host name copy in manufacturer information
Date: Fri, 25 Dec 2026 10:38:40 +0800
Message-Id: <20261225023840.179926-1-26031212453@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkB2_P4x1y1r0kU7AA--.38752S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCr15Kw4rArW8XFW3ZF1DKFg_yoW5XrWxpF
	Z5CFy2g3yUtr1xKanrWa17AasYv3W8JFyDGFWjk3s5ZryxXryqv34vkF4YyFn8tw1xuFWj
	vF4vqF1Yka4rZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8JV
	W8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20x
	vE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v2
	0xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxV
	WUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfUOTmhUUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUSBWstMmNZdAAAsq

The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
from the SCSI host template name. If the name is shorter than the
vendor ID field, memcpy() can read past the end of the string, as
reported by KASAN.

Use memcpy_and_pad() with ASCII space (' ') padding so only the
available bytes of shost->hostt->name are read and any remaining bytes
in the 8-byte left-aligned ASCII VENDOR IDENTIFICATION field (bytes
12..19) are padded with ASCII space (20h), per T10 SAS-2 section
10.4.3.4 ("REPORT MANUFACTURER INFORMATION function") and SPC-4
section 4.4.1 ("ASCII and UTF-8 data format").

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v4:
- Add T10 SAS-2 section 10.4.3.4 and SPC-4 section 4.4.1 references
  for the space-padded ASCII VENDOR IDENTIFICATION field, as suggested
  by John Garry. No code changes.

Changes in v3:
- Space-pad unused bytes in the VENDOR IDENTIFICATION field with ' '
  using memcpy_and_pad() per the SAS/SPL specification, as pointed out
  by Martin K. Petersen. Dropped John Garry's Reviewed-by tag due to
  the change.

Changes in v2:
- Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
  instead of memcpy_and_pad(..., 0), as suggested by John Garry.

v3: https://lore.kernel.org/linux-scsi/20261222023136.22692-1-26031212453@stu.xidian.edu.cn/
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

