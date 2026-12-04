Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366249;
	b=tMajIoCYPAZfDztHvW/MpOTnKjRTVbIA1KxwEhfm+ZKQFlxxk/IH9NWgIEt5i0hHcqoz
	 tqqhNCcrrXkKlCzDSScoAvV8Wk3sxWqVn60n7CiQxVGzA7x0Ab//bgqbGDkaBSwbbtQT5
	 4A1JyJMnxAYSxVhm4WRcOsypElfIkTv9WMWj1RLTNYkza+KREI5Hb3mjhVMjWGsqaksA8
	 atoOcuJGlWhP6ATbZpE2gMcBhfUrl53TPQSt50FoEQb4/o4QLNXGnj54Cat8cW80Sb0UA
	 TUurDrMsh7DTwXxXKXRtNA/SzA8d50HjsWLyYzcM2bTxnJmYbyJb7tGT5x+mlROZVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366249;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wr1A4EMehe9rA9kVPlzds5rgepBNPEyFf36JChuiJVg=;
	b=YIx6JnFaLYnDVehGy6teNpChHGhtmzcRmBvKh4hmQnAzULr7rQn7QOHod0JCCumRnw44
	 +th2jhd6AylcuKUZ0X4BZf4n/mZQf2YCYPVxRi6tnshaeM9jyEva7hn8VF2edSIZmtWtG
	 Mwdza8KgYFfEoFuJuCuCcoMFwphwRTGoKGfjlQ2JAk5eNSN5HegI05hN1ndwzkK7jLY27
	 hJ7FxIifLOxoU1Gdezns8jihx4hDhe5UYz17cyrp6c5ghxTUhtHsD5mrqcvwFBMzBbOPe
	 HydIMnsyTFTL7JNnMn7kcqB3IQCl0gxY3sr0Z4o+BOBERvRKeFMMoMc/e6zHGuBRxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="seNMJp/p";
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42F4D606A322;
	Fri,  4 Dec 2026 06:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=seNMJp/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=seNMJp/pTZh2oIqejGJus6A0P2nrFH7I7xsTk6y1x3BjXvQuAMoCu5grxTAXnJcnWeL59uLJc8XvT
	 wmiHA5TZLm5ssR6HFFn1wBKP2Z8vJG3OzitOQKvI1yPmli0whoTJeuPev68xBafBgbVIFeLT0W8lEm
	 I2BXJVU0AiCL4858=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b125f87568-de46f;
	Fri, 04 Dec 2026 14:36:55 +0800 (CST)
X-RM-TRANSID:2ee26b125f87568-de46f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b125f86e8e-8d104;
	Fri, 04 Dec 2026 14:36:55 +0800 (CST)
X-RM-TRANSID:2ee96b125f86e8e-8d104
From: Hongyu Guo <guohongyu@cmss.chinamobile.com>
To: linux-scsi@vger.kernel.org
Cc: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	stable@vger.kernel.org,
	13057616121@163.com
Subject: [PATCH] scsi: leapraid: bound the phy index used to update card links
Date: Fri,  4 Dec 2026 14:29:38 +0800
Message-ID: <20261204062938.344219-1-guohongyu@cmss.chinamobile.com>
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
index 77ffbd6ddce4..7468276b4a10 100644
--- a/drivers/scsi/leapraid/leapraid_transport.c
+++ b/drivers/scsi/leapraid/leapraid_transport.c
@@ -1146,6 +1146,15 @@ void leapraid_transport_update_links(
 		return;
 	}
 
+	if (phy_index >= topo_node->phys_num) {
+		spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock,
+				       flags);
+		dev_warn(&adapter->pdev->dev,
+			 "%s: phy index %u out of range, max %u\n",
+			 __func__, phy_index, topo_node->phys_num);
+		return;
+	}
+
 	card_phy = &topo_node->card_phy[phy_index];
 	card_phy->attached_hdl = hdl;
 	spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock, flags);
-- 
2.43.0



