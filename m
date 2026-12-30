Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.126.93.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619697;
	b=KdS3rV87MDXq2ML/9DWhqYV621qYXN08lxSWFUOh244s20kbrHXeM/QIvXYy0W6lYpi/
	 OpkDWA/FtY1BqDG30LeaLiaGmLPWablTqP/fKtXjPZa8+2tnE1PxFZGPt3m0W7FCYOcTL
	 PVGTHXTF7eWLCNOeZrQ+DGwnKcSq6AXcaQhayWlauxJLibpf82E7bsNIreELTCrpeh0/N
	 ItKX9wWn2G/IVzA95pjcN/H9kYhHw9Eja1h9/441vFHD8rFm8abLOTSkyqh/MZDEC1Pfm
	 UQRwEjkbunxIponp3eJqFeIUhuzy/W07w9CFmyZv0K0eMWc69eSJkzfzezOJSFI2qhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619697;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=6b4hJNxkUDQk+5OPlpTYGqFCojZpOk6Ad4oxhoaPVYE=;
	b=ejGxhgdfLM0hp7rQ/m7/4G4dcRIxE4uHT0EId04MzBp2b7p46UOH3QaLmzNzno2gS6QG
	 CzKJnc1bhGQ40DitGgVXZ2oW5rAXhzLSOW9N//E8nX4lJNEgYFp1GTRM4vPhzVJdFQHPi
	 EXtVQz+/uAlpCXGiemgcyjqMxPjiuVTR95fpFYBb5y5Be48qxMjbJEpewXL2eoXoi7V7R
	 Ofa/6W593qqRLapAAo5RJ9S1Mls03Tj/Xqv9I2KVDpIfzCrxfle96hLpWFa00yEIU2R8U
	 SzxAifL0PQfaJXN6OzXkPUuAXXCEJ8SaD5+TvvWe8gfawrZCzuwJC99kzIt8tQKMpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=gcbi2w3Z;
	arc=none smtp.remote-ip=103.126.93.186
Received: from mail-m93186.xmail.ntesmail.com (mail-m93186.xmail.ntesmail.com [103.126.93.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4079606A682;
	Wed, 30 Dec 2026 08:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4079606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=gcbi2w3Z
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8ead7b;
	Wed, 30 Dec 2026 16:34:45 +0800 (GMT+08:00)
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
Subject: [PATCH 2/5] scsi: leapraid: Fix MSI-X CPU mapping
Date: Wed, 30 Dec 2026 16:34:40 +0800
Message-Id: <20261230083443.464248-3-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230083443.464248-1-doubled@leap-io-kernel.com>
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c61660b203aekunm37e18f50a6778
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB5IVh1PHh9DQk5CGRhPQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=gcbi2w3ZxPkiuo/Br4q+i4XuzGdxFn9oZfVp+l1DTueBNi+cU9pfbIjWi0I9rtsmH/7vUVl41bIZSUK39gahZXHu4625oSbfdeEK3oJbAV3+ou5tBL8hOYUvvSluwKvSGTY91e/I4uc1y7fP/TMm7TEf21ODZKMxkNB2uaEZnFftcbgMAcOJDmx0blJgImRPDNKha6bHJeHraNC8PTXpiIN3HRtrEN19EitmVXwmvAD7YOUtOvJYH1tv3wQFp0dD9sebI00Spc+uQHdGZExIYptPGGDH5OjRKg5AEPEm9+Ld/Sx/yrnd235IYCXrkX6m+bDV4wLTsIC0B/oGa1kCCw==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=6b4hJNxkUDQk+5OPlpTYGqFCojZpOk6Ad4oxhoaPVYE=;
	h=date:mime-version:subject:message-id:from;

The current MSI-X reply queue mapping only considers online CPUs.
CPUs that are offline during initialization are left unmapped and
default to reply queue 0 when brought online.

Iterate over the entire IRQ affinity mask to ensure that offline
CPUs are also mapped to their corresponding reply queues.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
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

