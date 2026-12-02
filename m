Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213117;
	b=W3+48Menr3YetuOCimAgEvIDxDV434QfXBmv/PLrmI0BbCtadHKLKwucVUBgO6bSFPbl
	 4MWkq9vaOlJmEo2Oc+kIPaWgWVmgMKjEXZLsCqCApmgTVQwuOx5zoHtlJ6iehkZOrBNav
	 d/3yllZ3pGlmjg9L+hH5d/Ko7IBM/2JJhMp4kvecBMc/uDqrpsc8uxda4IfEzWrRVzpHq
	 sTWEsrsze2L91Z3i63vND9Vn2PMxhIlchxmwfgrx7/5hurJ1urvHaVQ4jiHPLbgYgk18x
	 2OSENpdijA/g5zP0rQMCxI9Ua0kr7USaTqCCSrxiooNkQzzLtbLVZdSFsm8JFIb7V9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213117;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=N8k+OfRj5eon3btz938/DXOlrx3cWJLWOhn2VOVNt40=;
	b=fghHml2U3OpZqNY4XLapQwFIqnaeEWErJSNYRuBCw/pc8mF3tFM67YG7H3yAP+i8+NAW
	 M09qtmva+K/5VMj0SW+b3wMuAiyxjcYozxw9omW39aiO3tTP1/TAk7pC0l5neqBe4UgNU
	 rVMBXS1Ph3jngxhZIoZq7LYvZzud9sJSzVBu/K3YJv5XogiQvTijvo+/r0DPbGOvf7NPk
	 5deD0J7HJ2Ls1GO58oqKBpysuPFM/8EGRCuz9BDL+PBGQQUfnEmcFWwfwhuTOWcUeA9h1
	 bIFhXoys1vSYc5RaT4XYRGxLa22LspI8KNc3STVHRqaFGrAo6VsGM7fKB8lRW73+ZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E624606A31A;
	Wed,  2 Dec 2026 12:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E624606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=N8k+OfRj5e
	on3btz938/DXOlrx3cWJLWOhn2VOVNt40=; b=d+JOvB3XE4iU6feOB0Mf6dtv+w
	vsTz9KnLDKyOBOwck1n1V1FEG4eGD0rqCQ4jaCuxdRWnslADNWQACm5VXQiMwBrT
	fK8f/yGZdz3z02XyNnl95mYNpHPF6GkH9tHIWOxkVuJ/oPpyPyYYp8mFZO7oZ8Jn
	F5jL/+R3mYPBWOx+Q=
Received: from q.localdomain (unknown [113.200.174.40])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGCPtbCRBr+OB2Ag--.3541S2;
	Wed, 02 Dec 2026 20:04:50 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	Ming Lei <ming.lei@redhat.com>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] scsi: core: Protect host_busy reads against tag set teardown
Date: Wed,  2 Dec 2026 20:04:43 +0800
Message-Id: <20261202120443.15341-1-23159100078@stu.xidian.edu.cn>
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
X-CM-TRANSID:BbQMCkAGCPtbCRBr+OB2Ag--.3541S2
X-Coremail-Antispam: 1UD129KBjvJXoWxur4fXF1UCFyDtFW5Kw4Uurg_yoW5GrWDpF
	W3Ga4YkrZ8Jr40gwsaqFy7t34F9rs7JFy8CayrGw15Zwn8XF9Fy340ka4UXFyakF4vkr47
	JFZ8tF45Way5GrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBKb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r
	yUMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x
	0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIx
	AIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8X6pDUUUUU=
	=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQUPCWsO4trEtAACst

show_host_busy() can race with SCSI host removal. scsi_remove_host()
drops the host's tagset_refcnt reference and waits for the tag set to
be freed before unregistering shost_dev. During this interval the
host_busy attribute is still accessible, but its callback does not
hold a tag set reference while calling scsi_host_busy().

The busy iterator dereferences tagset->tags. blk_mq_free_tag_set()
frees this pointer array before clearing set->tags, so a concurrent
host_busy read can observe a non-NULL pointer to the freed array.
The global tags SRCU domain defers freeing internal tag objects and
request storage, but does not defer freeing this array or pin the
tag set for the sysfs reader.

On older kernels with a per-tag-set tags_srcu, the same missing
lifetime protection can also allow the reader to enter an already
cleaned-up SRCU domain. Switching to a global SRCU domain removes
that failure mode, but leaves the pointer-array lifetime unprotected.

Take a tagset_refcnt reference before iterating and drop it afterwards.
Return -ENODEV if teardown has already dropped the last reference.
Otherwise the existing tagset_freed completion keeps removal waiting
until the reader has finished with the tag set.

Fixes: 8fe4ce5836e9 ("scsi: core: Fix a use-after-free")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/scsi/scsi_sysfs.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_sysfs.c b/drivers/scsi/scsi_sysfs.c
index fe54792ed69e4f0e91b1203c2f106606ef865154..b435ad46558cd156b3c83bfeec97a9617d649245 100644
--- a/drivers/scsi/scsi_sysfs.c
+++ b/drivers/scsi/scsi_sysfs.c
@@ -383,7 +383,16 @@ static ssize_t
 show_host_busy(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct Scsi_Host *shost = class_to_shost(dev);
-	return snprintf(buf, 20, "%d\n", scsi_host_busy(shost));
+	int busy;
+
+	/* scsi_remove_host() frees the tag set before removing this node. */
+	if (!kref_get_unless_zero(&shost->tagset_refcnt))
+		return -ENODEV;
+
+	busy = scsi_host_busy(shost);
+	kref_put(&shost->tagset_refcnt, scsi_mq_free_tags);
+
+	return snprintf(buf, 20, "%d\n", busy);
 }
 static DEVICE_ATTR(host_busy, S_IRUGO, show_host_busy, NULL);
 

