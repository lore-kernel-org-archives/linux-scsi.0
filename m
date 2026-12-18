Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580816;
	b=uMx5PdwcIDA05My1XpYJCm5i7RmXPC/bw9LgLuksna6H9nnaliTszoDWG2ROLWjhxIlo
	 FUuigkNKq9Ku0toe3fEF6xe+/WPt/hh7gMhBE1s7Cqv1LoL5QptXYY3tstlZilNtG2Lxs
	 TZzITdJGOzL7xTRd1FFuXzOv682RbMYAa3H4u8e0+4Aephi0qvS2qSMwgzV10Q0lrgRvo
	 J8HhS0TsQQSlFtZar97XcUwHhdon2U2uvOmpXtVKMgXBhetiukE0oPsi+dz9vxqPBgmDc
	 7TF0FWXKj8f4ClzkxA1Rt1s0M6g67VBxahsI/gf2Y0hw5lPKQ0EXojLnd8gidLztfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580816;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XJfepOWPnCfa/l5IfJ9VMeRO+SfMyq1mC1D+i2Nx2Ao=;
	b=iP9OSq9xinlEXn3J2ZffHKIYNoTDBQ7z0JaZPIfFa9X7/4VZrrgktPDupSzh3OUgTyTK
	 Fi/jCDC3X7MaE4To/gJUDtt6S6NMoVliIEgQRd0XU5AFcjQlkaj+D2LXOD00tRjhgTHlk
	 CnkEKfKUrZidFGB8kg+AAn3tl6CajxfArZ7z9WobEqxSW4mS3ps/QqxVu4rkPPf2i54q4
	 kIMmWh7UCTwThjfCmMmLsujytkBM/ZIhkZBfU9jwHTy6uvfdxyLyJ6qRxBd1siRPhMD8W
	 wg2BAOEbtJP7Fm29brDqSQhNt9yxR6HoyY4MY/erthKzto0bSCLBXqURZw1NV+2Ni8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3457606A33B;
	Fri, 18 Dec 2026 08:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3457606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=XJfepOWPnCfa/l5IfJ9VMeRO+SfMyq1mC1D+i2Nx2Ao=;
	b=RJVEuXNGGzhJjIieMlL5SUCnXY7cchbbJpwBhNYTegqovF33EBZHoRgipw1Lyg
	AlJ9PiXIKl60lppv3n65XmFnqqx9sv54j80ET2LehGrTxQNmG+WEFGmWrz2+VxoB
	fi30bbd4JGx5JbTiMfSeM2LK04INKx76sAA88SykXxvrQ=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGaJsH6CRrhRUJAA--.7958S2;
	Fri, 18 Dec 2026 16:00:08 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Satish Kharat <satishkh@cisco.com>,
    Sesidhar Baddela <sebaddel@cisco.com>,
    Karan Tilak Kumar <kartilak@cisco.com>,
    "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
    "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] scsi: fnic: Free request tables when SCSI initialization
 fails
Message-ID: <179758078377.15012.15506324165150740975@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 15:59:43 +0800
X-CM-TRANSID:BrQMCkDGaJsH6CRrhRUJAA--.7958S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw4DKFW8Cr1DXFWUZw13urg_yoW8Zr1DpF
	WrG34YyayYg3Wjkws8Aw109r1fursrCrWUCFWxKw1DZwn5AFyvy3WktFW7WFsxGrWkZF4F
	vFyqyF1UuF4UJr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Gr
	0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU0b18DUUU
	U
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgULCWsj9+GC-gAAsn
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

fnic_scsi_drv_init() allocates the per-queue request tables before
registering the SCSI host and creating the request pool. If either step
fails, its caller skips the table cleanup and releases the fnic object,
losing the allocated tables.

Release the tables at these failure exits. Keep the existing partial
allocation cleanup and successful initialization path unchanged.

The FDLS conversion moved SCSI initialization into a helper and removed
the old common error-path request table cleanup.

Fixes: 9243626c211e ("scsi: fnic: Modify fnic interfaces to use FDLS")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/scsi/fnic/fnic_main.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index f13c381a66d7fadaebe925c909b8bf21542c6305..e48e1515a919796ac78e53accb2f617042f32e39 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -653,7 +653,7 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	err = scsi_add_host(fnic->host, &pdev->dev);
 	if (err) {
 		dev_err(&fnic->pdev->dev, "fnic: scsi add host failed: aborting\n");
-		return err;
+		goto free_ioreq_tables;
 	}
 	fc_host_maxframe_size(fnic->host) = iport->max_payload_size;
 	fc_host_dev_loss_tmo(fnic->host) =
@@ -685,10 +685,15 @@ static int fnic_scsi_drv_init(struct fnic *fnic)
 	fnic->io_req_pool = mempool_create_slab_pool(2, fnic_io_req_cache);
 	if (!fnic->io_req_pool) {
 		scsi_remove_host(fnic->host);
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto free_ioreq_tables;
 	}
 
 	return 0;
+
+free_ioreq_tables:
+	fnic_free_ioreq_tables_mq(fnic);
+	return err;
 }
 
 static int fnic_nvme_drv_init(struct fnic *fnic)
-- 
2.34.1

