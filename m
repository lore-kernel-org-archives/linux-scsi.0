Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534092;
	b=Ld3izoWANZr+pWzJT6qQHG0pP/GI8Yy5bofvor0YZWy+BaMnxLxc/uXJlYt2awpwyWdE
	 JYdQx6Js1tO9tv1QwXF/aZgwdxuMIptRFXLTDdoAkZnxqJDyZmhYCdrE7NxTgXbf6mE+C
	 GBd9ksNQaP8+74FMfZm5XDvGa69tChfC/+MamHjLffBd/MJAJRBfaFzUI/vTWSzMM9Ev/
	 WbnQxsRWhGILf/t2ALwE8deifPSpQ2Bx1ahA1OyAiemkjryRz3ft3fanx/Tx/uc1jmcT3
	 YTgJGHxe3B/9OpAPb/Wvkll/ACQWs78ZfFbS0OcaixSgSkjf9TDOc7IbaRa+GXQZsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534092;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:X-CPGS-Detection:X-Drm-Type:X-Msg-Generator:
	 X-Msg-Type:X-Reply-Demand:Message-ID:Date:X-CMS-MailID:
	 Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 X-CPGSPASS:X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=c01MYWPcs2bUype4YTFzDNDRreVRbSqtTHS8qyT75iA=;
	b=Aa666S47mbLrD7i44nLf8Gc5xFuCd2ZS2aGKpBiaTQa0+WircDymKTy7tcYNNOfTK4+z
	 kTdVfJOt9lFLQQ+0bm4e/xmZA56W2OKHxCm7RwC0eQ0t3Yu/QtgNkZHBe/ZUhdepqWgps
	 xOzEwhehYbfYOo1Uqtgu5WPLwBtS5x/YZf4t9q7BS0pUzq13I7EIQeuu/1DATrKiz7quT
	 A1B5h4CD5KK4M7vL8UpIRJb+dAxR6Df7T5H6/VHPZoeb7LnsJedXLe5s/F15wjeISYJTL
	 Mt8RixJPB5dPOP0lrRkPy/mh7b2jBM3otrFn4au38uDY7xGEJ0FrYuEbX1PVy8Qy6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EWb0wjsH;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3246606A31F
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 08:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3246606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=EWb0wjsH
Received: from epcas2p1.samsung.com (unknown [182.195.41.53])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261229084803epoutp04fb3b630d133f1a6cb40c8634121e0ea4~1rTg946k60940109401epoutp04K
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 08:48:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261229084803epoutp04fb3b630d133f1a6cb40c8634121e0ea4~1rTg946k60940109401epoutp04K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798534083;
	bh=c01MYWPcs2bUype4YTFzDNDRreVRbSqtTHS8qyT75iA=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=EWb0wjsHzZbTZcvylDN3NqImEZG90sksEgqmLzqy/ScBOvfnJoL1otyJaOOHSEVv3
	 +R+BrKWw/ujyXpPrX5Wv25aoJMnvzuD85s5ggEHdwap0dPtXVXVhjnC0nSOTJaJoOz
	 aLw4URClcUfmWll7C6qbGvo+Ie357OT5NMzh5GiY=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas2p3.samsung.com (KnoxPortal) with ESMTPS id
	20261229084802epcas2p33dfd9d559776993b785f541606b53983~1rTgc4BZQ1525715257epcas2p3b;
	Tue, 29 Dec 2026 08:48:02 +0000 (GMT)
Received: from epcpadp2new (unknown [182.195.40.142]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jz6Kt4rZPz2SSKb; Tue, 29 Dec
	2026 08:48:02 +0000 (GMT)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH] scsi: ufs: core: Use div64_ul() for request latency average
Reply-To: keosung.park@samsung.com
Sender: Keoseong Park <keosung.park@samsung.com>
From: Keoseong Park <keosung.park@samsung.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, "bvanassche@acm.org"
	<bvanassche@acm.org>, "beanhuo@micron.com" <beanhuo@micron.com>,
	"stanleyjhu@google.com" <stanleyjhu@google.com>,
	"James.Bottomley@HansenPartnership.com"
	<James.Bottomley@HansenPartnership.com>, "mkp@kernel.org" <mkp@kernel.org>,
	"peter.wang@mediatek.com" <peter.wang@mediatek.com>,
	"can.guo@oss.qualcomm.com" <can.guo@oss.qualcomm.com>, "hare@kernel.org"
	<hare@kernel.org>, "john.garry@linux.dev" <john.garry@linux.dev>, Keoseong
	Park <keosung.park@samsung.com>, "himanshubatra@google.com"
	<himanshubatra@google.com>, Daejun Park <daejun7.park@samsung.com>
CC: "linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
X-Priority: 3
X-Content-Kind-Code: NORMAL
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <1860250540.01798534082663.JavaMail.EPCPADP2NEW$@epcpadp2new>
Date: Tue, 29 Dec 2026 17:10:06 +0900
X-CMS-MailID: 20261229081006epcms2p5f595a0a0a6da0f9562a32ce0510ccfc0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261229081006epcms2p5f595a0a0a6da0f9562a32ce0510ccfc0
References: <CGME20261229081006epcms2p5f595a0a0a6da0f9562a32ce0510ccfc0@epcms2p5>

read_req_latency_avg_show() and write_req_latency_avg_show() divide the
latency sum by hba->monitor.nr_req[], an unsigned long, using div_u64(),
which takes a u32 divisor. On 64-bit systems the request count is
truncated to 32 bits, so the reported average is wrong once the count
reaches 2^32, and a division by zero occurs whenever its lower 32 bits
are zero (e.g. nr_req == 2^32). The existing zero check tests the full
64-bit value and does not catch this.

Use div64_ul(), which takes an unsigned long divisor and is the same as
div_u64() on 32-bit systems.

Fixes: 1d8613a23f3c ("scsi: ufs: core: Introduce HBA performance monitor sysfs nodes")
Signed-off-by: Keoseong Park <keosung.park@samsung.com>
---
 drivers/ufs/core/ufs-sysfs.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/ufs/core/ufs-sysfs.c b/drivers/ufs/core/ufs-sysfs.c
index cf49ad0..e4b2bd8 100644
--- a/drivers/ufs/core/ufs-sysfs.c
+++ b/drivers/ufs/core/ufs-sysfs.c
@@ -864,8 +864,8 @@ static ssize_t read_req_latency_avg_show(struct device *dev,
 	if (!m->nr_req[READ])
 		return sysfs_emit(buf, "0\n");
 
-	return sysfs_emit(buf, "%llu\n", div_u64(ktime_to_us(m->lat_sum[READ]),
-						 m->nr_req[READ]));
+	return sysfs_emit(buf, "%llu\n", div64_ul(ktime_to_us(m->lat_sum[READ]),
+						  m->nr_req[READ]));
 }
 
 static ssize_t read_req_latency_max_show(struct device *dev,
@@ -934,8 +934,8 @@ static ssize_t write_req_latency_avg_show(struct device *dev,
 	if (!m->nr_req[WRITE])
 		return sysfs_emit(buf, "0\n");
 
-	return sysfs_emit(buf, "%llu\n", div_u64(ktime_to_us(m->lat_sum[WRITE]),
-						 m->nr_req[WRITE]));
+	return sysfs_emit(buf, "%llu\n", div64_ul(ktime_to_us(m->lat_sum[WRITE]),
+						  m->nr_req[WRITE]));
 }
 
 static ssize_t write_req_latency_max_show(struct device *dev,
-- 
2.25.1


