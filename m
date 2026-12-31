Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717348;
	b=DuzdwMuLCcuwRaPuVh8h3O5P0Gn8oAS+MEuiTlSNcxyR1bdDycYxbwcr5S2wie4sVqCn
	 QthohGLkheE1RFsK0mLuUGwZZtsN0jiQ3Pzd99qJlW+tKMu1OK+IezTvHcLg+U4enP+Cd
	 iVFLVyN64qOX0wVLBNVhV7UOBBRnxu5qSUfTkC9jrFRg/dOIqyk5dSUKtIVoeQ5d3l8Ap
	 XQhjKaowXooXVSlZ8e2fKxcfwBXH/5PN1yeF/7Fnis7ceQyVYja321XhiDsOzP4f7SGGA
	 WsI/LtNSKZrmn3675SRlj7LWbVJS78pgCsxJjzLtPAvbrQ/1uFg6uBzGRDkTsK2Taog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717348;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3cyDngKG/DHEg0LB+KtXDQbKNTAxfomDHfQ128xgB0Y=;
	b=yNIu1tpYhq8gPDc8ditepFEDuex5uJmHZZHkpw0xKL/sdCegCahX8h7iqDy/ws4afb/s
	 evXTwR256K3un0+N5n8ElqFtJIZpQBzdI9ns3gRotNzs7gH1KJQ6j9UTFypcwIlaLVKoj
	 VYJEbXNBe6OTp7ISQSj9emK+cfdYGlPGe2CfhC4Z7Q1z8LEYuuVSWAirAd+fY8Y1I9RWv
	 w+qDqr3kS5b96ttQF8I1TQ23hxSvSF5/B/n99Qs0xqDtcjes2ZMBsyYbVrZ7/ZODcSI7H
	 W6vhW3wYUq8wOh9geJP6bVJ/GjheGPLjnyHySJHCyVclVS0lh9Si8dpDPmiGD6SzaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=qRleRHHM;
	arc=none smtp.remote-ip=160.236.52.91
Received: from mail-m1602365291.xmail.ntesmail.com (mail-m1602365291.xmail.ntesmail.com [160.236.52.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC84606A68A;
	Thu, 31 Dec 2026 11:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC84606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=qRleRHHM
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df5fcde;
	Thu, 31 Dec 2026 19:42:14 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/5] scsi: leapraid: Fix MSI-X CPU mapping
Date: Thu, 31 Dec 2026 19:42:08 +0800
Message-Id: <20261231114211.602265-3-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231114211.602265-1-doubled@leap-io-kernel.com>
References: <20261231114211.602265-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2cbe862cb03aekunmfec901ef188a92
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCH09KVk5LSkpDGEhMHRoZTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=qRleRHHMWmHs7LSl87uxZZW/VhXC3LBJwDH9BsTCHWKbYmdP71ygaLoVF16xl2nx4F34GAfr2SzHyHfmXyInZBSbF7WDqpGARCrs0vrox9I+Pb/CBH+xpkXF6j+ojcTHsCOFk62DAnujCOPOsYo2Hqbi/YcRLWXE98e9nv6Ootjmq1x5znbpsAeuH5ySxE5Grpkghv22usJj6sx4pnVtUWDTF0MKFwlKAl82D/kTXJa/wrDL3HTF3zBQsN6wKPLQwtNFbvU8t8UmJAUIKQ2Dr5AHbaRrMNPOVH9NnnmMM4JGq/0VRcHHLdX/xGc58oMkZgzkp7bUWBLlezkGInGE0A==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=3cyDngKG/DHEg0LB+KtXDQbKNTAxfomDHfQ128xgB0Y=;
	h=date:mime-version:subject:message-id:from;

The current MSI-X reply queue mapping only considers online CPUs.
CPUs that are offline during initialization are left unmapped and
default to reply queue 0 when brought online.

Iterate over the entire IRQ affinity mask to ensure that offline
CPUs are also mapped to their corresponding reply queues.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 1c5ba04b79ad..6bc95b367929 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -7032,13 +7032,9 @@ static void leapraid_map_msix_to_cpu(struct leapraid_adapter *adapter)
 			goto out_apply_irq_affinity;
 		}
 
-		for_each_cpu_and(cpu, affinity_mask, cpu_online_mask) {
-			if (cpu >= adapter->notification_desc.msix_cpu_map_sz)
-				continue;
-
+		for_each_cpu(cpu, affinity_mask)
 			adapter->notification_desc.msix_cpu_map[cpu] =
 				int_rq->rq.msix_idx;
-		}
 	}
 	return;
 out_apply_irq_affinity:
-- 
2.25.1

