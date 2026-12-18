Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583769;
	b=hrshqhVM3xtjY14xl3tme3mQymyjQ+oGl/l0LkBCf50TH1KKGMpp6sXWV3/nteIrN3oO
	 xYFORp8kuelkxUz4Kn3nDp/N7+jfw1EYoYiw2Y658UOLyaBDUNWdNKurh+M2VhOoLoBpw
	 cXfXWgkUmdhuPP26j8b7Oxm6xr7zOrlyow79SM1Aliy09s81y2rOYJfFh6lv1l2UxmtQq
	 0+8BQSAdE61Cgiyl+Y/khrfHBBRxanT3orSZss34lnfr4vCmV6H+/iVlwAXgGzL01b2jx
	 5XKbt1Gw9sMSFNpykN3NyJrTa1fK3IIpZmNCKpjZOaYegVNXmV2lf3UTaE5PMOpo1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OmDY5GWMV0ZKDAHgZYfdzhpx9AzoOe8u0L3Ec740Q/w=;
	b=X8R+iZm7JdJiXGaY7l9wfvW1uYa7y0NOI5wH0vJTCkBaHj2w38BOh/7+Mwh0P6CnrSZ+
	 gnhoiUe7acaEs5h4mWuMn25wPycYCm9xsacWkMGb51bDppEzqPF0Lrlq3R1v045GTEH+I
	 SnZSjqMxjgCuSU42FAcve4IR6ujyaUe+Bi8cS3uKpUHFLpbWkknn7dnmz2L0XaOdhjq4g
	 8V6EWTMwwU9TjFZKblcHUzioH0rPE6uloGVUIKwv/mK6QD0djFjEs9A3+UDxqhkumAFuz
	 8IkFCqDV85Srbq1Wr285RiIib0ZXXrFFMqlfylSLTx0WDJgTkqafyWWU6ToDxLCqfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA7BE606A334;
	Fri, 18 Dec 2026 08:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=OmDY5GWMV0ZKDAHgZYfdzhpx9AzoOe8u0L3Ec740Q/w=;
	b=1ev+ODUXZWICK6QoaKfAsGjGRI86EOsruR1wMntEltMIDrX3CNHa3ci44Vh5sF
	3/HjvM5JRw5D3Y7RcXSjDEu+F6KSEDBwUfFFhjaSrKTAtVt8QZB9S+3K1kIrGUji
	JTnkwsZBki+SXGV67bPBZwN8/+Wzps00O109XhkdYK2lQ=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkDm7jOK8yRr_2cJAA--.7324S2;
	Fri, 18 Dec 2026 16:49:15 +0800 (CST)
From: XinCheng Wang <26031212453@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
    "Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>,
    Jason Yan <yanaijie@huawei.com>,
    linux-scsi@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH] scsi: libsas: Bound the host name copy in manufacturer
 information
Message-ID: <179758374445.5948.6748716032853142323@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 16:49:04 +0800
X-CM-TRANSID:BLQMCkDm7jOK8yRr_2cJAA--.7324S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uFW3uFW8ArWfWw18Xr1kZrb_yoW8Wr15pF
	Z3GFy7WFy8tay8CwsrC3WxCrn5Aa18JFyUGay7Cw1F9ryxXryqyrWvkF18AFn8tF4I9FWU
	AF4DtFW5u3W5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9l14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU8xRhDUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAQULBWsj9gGIRwAAs6
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

The host manufacturer information response copies a fixed field width
from the SCSI host template name. A shorter name does not provide that
many readable bytes and KASAN reports a global out-of-bounds read.

Copy only the string contents and zero-pad the remainder of the field.
Keep the full field width for names that are at least that long.

Host SMP processing introduced the fixed-width copy from the host
template name.

Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/scsi/libsas/sas_host_smp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
index 2ecb8535634c1558b53772423daaec75fe6ee247..4bb390fc53c646c72bba4a0569176c02d0e78554 100644
--- a/drivers/scsi/libsas/sas_host_smp.c
+++ b/drivers/scsi/libsas/sas_host_smp.c
@@ -267,8 +267,8 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
 
 	case SMP_REPORT_MANUF_INFO:
 		resp_data[2] = SMP_RESP_FUNC_ACC;
-		memcpy(resp_data + 12, shost->hostt->name,
-		       SAS_EXPANDER_VENDOR_ID_LEN);
+		memcpy_and_pad(resp_data + 12, SAS_EXPANDER_VENDOR_ID_LEN,
+			       shost->hostt->name, strlen(shost->hostt->name), 0);
 		memcpy(resp_data + 20, "libsas virt phy",
 		       SAS_EXPANDER_PRODUCT_ID_LEN);
 		reslen = 64;
-- 
2.34.1

