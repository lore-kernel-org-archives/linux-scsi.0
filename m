Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369913;
	b=5Y3kyOFdCjgT+gnAiW1WMygxMP3dTMmLKU4gZlTjiAxwhXYb4SuBs0NrlWOdwR7YwazD
	 cR1DCdcyA/xD1UQrYA+oECviR2E2rjHpuURjc12wrAHySt1vCfzHjwPYmYWjb9KzX6Ygd
	 0/1VVQRLDvj6ueomE0OwAI/2ZTHTyOvFFCLTiAPyGdSVCKwi+wKcu4MdAkwkxIETkq2++
	 ILHxX4U04YGnWxhmFNwIL95d/qGvys1QGCFGKRaM265JvXKEW6VGdHzZJe1tZLZ5FHmHt
	 4FTh0yjOpD9YwdpouLxBdmFwrzb/o059+UPQJYtv9PFYk+IJQpdt8PcTiswImxAziXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369913;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FMgLHWwdknPup27guiEcegU1wcfgOMpZ1UuqqHcFnxs=;
	b=2ZdV1cCDd0dRaaXR37nxRe9HRxHtTma4iIi1XjK+4MqpACap6H683GPW8EJqj8bmFpIn
	 QAVDNN71hF7Vl7xDp66Ca1rjm6AUjuAPdcz2zJzz6CCnxQBw8D6Lvr6AamxQV7YY9DcTT
	 ekesKxK7aLThsLMDOJdbA9LrE6JArWIfa192f7o+yxH2TTUjL6hwZ5zi5xS0t1IyuBaSB
	 CKoa83suA4u0NAm2SEc2MeTciqu41pmwqIU8HiLI85DBOeNNwBzEaIuPkMnhkQXNLJxH6
	 eE4PfLzcVKGD+xMn4aICqb1tbfuEnqR3epDV59t0KoBDu9uy7ReBgYw9h0M4KgJUGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dGyL8h2M;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9969F606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 07:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9969F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=dGyL8h2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=dGyL8h2MkIGo3FUKxNyKQMp2z/XlSXfNAgqeX3PnFh/Wl12dv8bJY6KZAMNPMnfsFLJzH4f/4fKHb
	 NG9Fa656IX/OQbvkIHO57AHivBa4Pjtw71edYQ0tci8W8FQwruTb573HQqE3INnMIAbXNhGU7tt6Fj
	 2yy0jqvEu4kWGc7Q=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b126df54b1-43344;
	Fri, 04 Dec 2026 15:38:29 +0800 (CST)
X-RM-TRANSID:2ee46b126df54b1-43344
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.112.32.189])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b126df33dd-8f683;
	Fri, 04 Dec 2026 15:38:29 +0800 (CST)
X-RM-TRANSID:2ee96b126df33dd-8f683
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: linux-scsi@vger.kernel.org
Cc: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	13057616121@163.com
Subject: Re: [PATCH] scsi: leapraid: bound the phy index used to update card links
Date: Fri,  4 Dec 2026 15:31:12 +0800
Message-ID: <20261204073112.348777-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204072921.348716-1-guohongyu@cmss.chinamobile.com>
References: <20261204062938.344219-1-guohongyu@cmss.chinamobile.com> <20261204072921.348716-1-guohongyu@cmss.chinamobile.com>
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

This is v2 of the patch I sent earlier today
(<20261204062938.344219-1-guohongyu@cmss.chinamobile.com>). The only
change: the out-of-range dev_warn() now reads topo_node->phys_num
while topo_node_lock is still held. Sashiko's review of v1 pointed
out that leapraid_exp_node_rm() frees an expander node without
refcounting after unlinking it, so reading topo_node after unlock
would be a use-after-free.

Please use this version; the earlier submission can be dropped.

Hongyu Guo


