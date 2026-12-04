Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369807;
	b=Rqoqdi/yAcO/6BM1WJ0d9GgAYsIY34lUiCj1tyqZkAEev5ny67s+tjFpdP+gDQztolk8
	 9QBvvr2QVehBeYx229hqGScwXiqd5M4J9fC25p48xRW/HJgW99OI8lwLq2eeEZUlG1AdE
	 ZtwQYsHa+xBs1JDm1COQuHx5Tdgvtv44VB1wlVDO2y79aecf8qMPnBTuIwEQ2bGjI3AkJ
	 fK4xzkaFpf7XTwD11EZ3xQQBwtbTHeNLEYTaVfSZu2c+rb5zuT6TYjYT2aFU+cHZs7WRn
	 oN6gABVyAMVzTtIgUyLokNYb7WLZgpC9415v5cZOgQgD1SVdpcqWYyDmUE9+RcUAKtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369807;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D6M9b3CsZoNZp9IzC6OJrUQPkTVT5nk1I04eEf5LN84=;
	b=CJwn9KCVmiYVioqFj29EXL2vvEH0ni/kuAeG5hs+pKkv5u+D5suLXdekkKjIe+gqHHFp
	 mjnNbdeMsGnqW2U7fiiYOYDZiVK5CfdQTt9zWbqkHLczU3Tgl+1xHd7W59vkWr/H1r7fU
	 x6+cDteCjhNLXvHwx/Ml8r4Yr1dlWGaRPRtPBunsAzyHR7l4qUPFuttBPtf/54QBOlFbZ
	 CgM+W2FSKNl5EEsLz103c+UAMxibEDNAarTrOiw5aPbGHPpKoL0UEs1zIk2OzbLsgS9cX
	 NYrrKKhd+K9ruQ/wsfWA9IoR5LeEY//HRmZiisVJk5Yr5TeWiRxThjdFDLeDb/c+8aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fEhKthPf;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 786A3606A322;
	Fri,  4 Dec 2026 07:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 786A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fEhKthPf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fEhKthPfpWPoM3zbhm1HnjVwxJz81H9Jcwu7ZxuY8Ik+c8PRAsdCH1mE99ocYglDfnJ2oIjVTM5q/
	 gl0PtYqu1c1y3E9h4QHWw/SfyVyFFD2gJT+lVdezMq+wN8jMVsz8zLeoxxllUCduM52I1gz2is1QRL
	 dMV9MWBIwIoaBFWk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b126d8b44a-a3d59;
	Fri, 04 Dec 2026 15:36:43 +0800 (CST)
X-RM-TRANSID:2ee76b126d8b44a-a3d59
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b126d8be60-93a83;
	Fri, 04 Dec 2026 15:36:43 +0800 (CST)
X-RM-TRANSID:2ee36b126d8be60-93a83
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: linux-scsi@vger.kernel.org
Cc: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	stable@vger.kernel.org,
	13057616121@163.com
Subject: [PATCH] scsi: leapraid: bound the phy index used to update card links
Date: Fri,  4 Dec 2026 15:29:21 +0800
Message-ID: <20261204072921.348716-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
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

SAS device page 0 provides phy_num, which leapraid passes straight
into leapraid_transport_update_links() as the index into
topo_node->card_phy[]. That array holds phys_num entries from the
IO-unit or expander page, and nothing compares the two. A controller
that reports a larger phy_num in the device page than the parent
topology node has makes the driver write past the card_phy[] array:
attached_hdl and the fields filled by
leapraid_transport_set_identify() land in unrelated slab memory.

Reject the update when the index does not fit the target topology
node.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Cc: stable@vger.kernel.org
Cc: Dongdong Hao <doubled@leap-io-kernel.com>
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
---
 drivers/scsi/leapraid/leapraid_transport.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/scsi/leapraid/leapraid_transport.c b/drivers/scsi/leapraid/leapraid_transport.c
index 77ffbd6ddce4..d480b73c6446 100644
--- a/drivers/scsi/leapraid/leapraid_transport.c
+++ b/drivers/scsi/leapraid/leapraid_transport.c
@@ -1146,6 +1146,15 @@ void leapraid_transport_update_links(
 		return;
 	}
 
+	if (phy_index >= topo_node->phys_num) {
+		dev_warn(&adapter->pdev->dev,
+			 "%s: phy index %u out of range, max %u\n",
+			 __func__, phy_index, topo_node->phys_num);
+		spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock,
+				       flags);
+		return;
+	}
+
 	card_phy = &topo_node->card_phy[phy_index];
 	card_phy->attached_hdl = hdl;
 	spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock, flags);
-- 
2.43.0



