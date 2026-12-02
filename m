Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171926;
	b=24oI2bPF2b4VS+yJKdeA5fx17TejJD5AdThhtfGVW4BXyQwncxaLrByQ83JGUY/yF3Aw
	 WafRtNYf8A/iBfdsM/7co7bYKe6t1oV8qAYA6SgAShyyiZURbnU7M/EA3IzxfLypcPppA
	 eGrGihLc3rWot68rXZ5tzYC9efru9Hy6rfHLT2xyd+fJjXlIH1CV7pUEvyu8UDPSl8F/Q
	 lRJic6GVdiIStsDU+e9tmsul+/rqllyUBeuUD4GKR6sa3AMMlxqw0ElmztbOE12+/VLGH
	 wWar96MMbMPW2tJ1DsMZnojP11qMllxWNg9irYlooUGe9mLl+nF6AQVo2Jo4TQwExTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
	b=V61uj9SMZ1SV9GBPnqDFpxReDU49rqpX96dq0Llc2RQWuQSUr72V4OGpUqv2QHpT/Nmm
	 R7i8V24zNJsVqNiFDtrGtf9IX6KXo5FHNsiGBht4zcNKJ80Q7twzB1davkoL2DLBiwNRl
	 4CIPDQKWqNHTKLlF3BCkrlW9VqMPqD/85Sgs0kU5v5w8SdkVzJmuR7uo/2sK7UJ+TCVpO
	 hwu6hSNBzgOLnBTaHh+MYUU0RJjWJsOC8s3u2SyTO2cQmy/S0qQrYn9SriEqyKmQjLYT5
	 lzja/AKbrkn8Y4sRI4PZ38q3EZOGiaZZSF77gv1ePJLJGUtb37MOGGkeFN8LIdgtB/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C6F606A320
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 00:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C6F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aNFqUKjn
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b592e9841bso11920598c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 01 Dec 2026 16:38:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171925; x=1796776725; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=aNFqUKjnyzGZctmatH4yPHHoPnDB4QiCZyI9V4ml/w7nwh9ig7rv1VAj5ag2nj0HT/
         /EeGQhcCfMp+cfBiF78T5xlX3JiRumFi95E68oq/Qy+hGyprzesz1LyK+6hUVumNglrD
         9RhvMWGhqFxMOksO0FjqDTD6IeI+HRXzTnfX/CHVnwtUXweRrhIEVcksS3kcWdsvNbu1
         7xZxYebOatkAm2GAueBtht/eBOxKvXs8nPotEc5fcXFDmDk43HNX1kc30HGiI4pdtPeW
         L+SManZKgrVd7NV1J0EN15xceN+5mXl/kuaDjQSHcjaxP2qFx/Vdw2VwIK/6uBmnr6pC
         Am6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171925; x=1796776725;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yxt6ou1RtuLHIPP9LKHKA219ZimRpG06c1A6yR0xPk=;
        b=U+w0IqYe2Ixc9Gw/sodY8qjiHfsBsYadt0/LEk1P7w90wKULgDbyAU4xuUJZ4G3FBI
         mEPJbYVQ0SSBE7igY3m3xCWsq48soxWwNoBL/OBAZsHqFxa23aywuZJFWtNWDMVWUuPQ
         WBddrzTHYU6kcTPASRGSCE2aPKoa92kvwl7Co6g5WgbFjkGzie5jFyytL5YTDI8B5F7P
         OOvEX05CdaaysU6IbbPG0sT9OipaWof55QOd+QoBt26ZN18aVXIEw10ILeNMAwYrmvkA
         /c8L5jfju7OdpNumR/+PPqpxDiKXoChJ00bApcgmLJgoodopg3zzKKjasNMxJjceJHNW
         hDhA==
X-Gm-Message-State: APuU4Z/+BB8Lkpio71LYBQu+5KNB52JbmH0Pc6hn4rdxAzvVeYuJjsw7
	1UaDG8Zp1hdioNzGqMxNfNSz+8rZvBVgWYnHAsqqfe184zaN1uLbYERtx74pBA1xhZ+9BdQPTv+
	aKw==
X-Received: from dycmv8.prod.google.com ([2002:a05:693c:2808:b0:386:c2e4:36b6])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf1e:b0:36c:b138:651e
 with SMTP id 5a478bee46e88-3857093fd1cmr43853301eec.22.1796171924642; Tue, 01
 Dec 2026 16:38:44 -0800 (PST)
Date: Wed,  2 Dec 2026 00:38:10 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003810.3419327-1-elkin@google.com>
Subject: [PATCH v2] scsi: fcoe: Fix use-after-free after pskb_may_pull() in fcoe_rcv()
From: Elkin Cruz <elkin@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In fcoe_rcv(), eh = eth_hdr(skb) is cached before pskb_may_pull(). If
pskb_may_pull() reallocates skb->head, eh is left pointing to freed
memory when validating eh->h_dest against the FC frame header.

Re-evaluate eh = eth_hdr(skb) after pskb_may_pull() succeeds.

Fixes: 0ee31cb5df4b ("[SCSI] fcoe: Fix broken NPIV with correction to MAC validation")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Move eh = eth_hdr(skb) right before the h_dest check and add a comment
  that skb->head may have been reallocated (thanks Hannes for the review).

v1: https://lore.kernel.org/r/20261125221921.1425747-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/scsi/fcoe/fcoe.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/fcoe/fcoe.c b/drivers/scsi/fcoe/fcoe.c
index a2cf65fac297..2ad52241f103 100644
--- a/drivers/scsi/fcoe/fcoe.c
+++ b/drivers/scsi/fcoe/fcoe.c
@@ -1368,6 +1368,8 @@ static int fcoe_rcv(struct sk_buff *skb, struct net_device *netdev,
 	skb_set_transport_header(skb, sizeof(struct fcoe_hdr));
 	fh = (struct fc_frame_header *) skb_transport_header(skb);
 
+	/* Re-fetch eh as pskb_may_pull() may have reallocated skb->head. */
+	eh = eth_hdr(skb);
 	if (ntoh24(&eh->h_dest[3]) != ntoh24(fh->fh_d_id)) {
 		FCOE_NETDEV_DBG(netdev, "FC frame d_id mismatch with MAC:%pM\n",
 				eh->h_dest);
-- 
2.56.1.911.g883d8bcb20-goog

