Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452399;
	b=DXDOCfNn5eLeICsJAzBjzW3iu1mEkYoeC70NrUm8rNQZnJbIM6kASofXAG+8kGteYIq9
	 VHgJ19ea/0G/OSBHy0SXSWo6PUvuVoU4AjEO6DibckDcid9wYMoRVPVSSE7jy74jo/SQ/
	 tWQQc89sShyT8iHFz0Jr2a49VQt4DKoaMiRGJjrgxM3EvXo/OSdtMKJQknTMUDw6yJJcI
	 ObSAweqWH2UvRsIk3uBa/987g4f1UQUNMDdrFd/LhE3hlHMI47LIJqHNCqspK7SlhIf5s
	 suw/SPXt6LPhe+L2eYX1aFyAqmIwttu0ylWdyR2dAiXG82bUqhZBoqcDH9PQLfjL/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4aO5NONlxPHWQG+zibdiLRcjAByXja9DmKGyDx3gOHA=;
	b=pNE5mAZSMb951ybmgGOHVPEGlyePLCd8KpVz2PgfqG5k4Ur5Cwj+96pP5tB9A6qnGdp2
	 3YTAUUUKm9K8dMS0z07uI1WnF2N7GJHct2PAXTE+ZXoHdKnXsA6tqsHnNKeNBq5vM238S
	 99jysuxKgUY5vP0AMMVjiL8ulG9H+a827rfHit/NYiieVbQj+8t5D1VzyJLGrEGLEvg2+
	 2fhPIZ7i69Cy2yQ6dtyhH7nytuEooavn5gHDccFK1lHJv2ft/8g55PN+geXtw032l7Bs8
	 UIZBUZKcTgtKHgPdMrOsvwFioqGCxV8yEFdhMPfZrMADtDjBca68XoYn2bgsJiGGMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO4ZsjAz;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E9860A2630
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 06:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E9860A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO4ZsjAz
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so2345443eec.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 22:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452398; x=1797057198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aO5NONlxPHWQG+zibdiLRcjAByXja9DmKGyDx3gOHA=;
        b=oO4ZsjAz73MXYwg8N2pRCM1o2XLulJnHdkqCaQ5djZVuQnOu7qusE0El0gKU1WThy8
         hj6tNM2hwO/A7FNeP2fLGB/DER1dpxOmSBRDVwyrTDic0Mwwspjb6gHAhXXcmsZp38hf
         gV9QYmLLESh9tq2dCC3Uk+bgrvSRPazu1PqxPkOJOmLexGYXnMowqRbOyGbf2Pa+XCd7
         Cbq96NVnZQQJaKkTREZHJ7KN08ymOj2HZoODLDJGoVYj5PySkRyKT7HqiKNg+8jfYYpD
         Qoz+bcFJwG53+CANCxmV2usz3EpyrzsU3Lo5w5BPXkAWXAodUVRAM1vZU77wP8VAB92L
         M3Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452398; x=1797057198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4aO5NONlxPHWQG+zibdiLRcjAByXja9DmKGyDx3gOHA=;
        b=yVnrZK0mOvyooBXXYYV42gdeMrFL5ov1WcgGnhoc9HCbphIFOXLlaaXkUbQgDIdgsS
         gXH715gzpr7jFIa+3LSsb8I80ADML9/CYRekq9ub2qkKRFMe2AyMwr23mLG7gkJB8vly
         +HouB/WGthO1/6pwOPqndDr9Mm+Ns1FozhDFyezLf0JNinHoeRPy0RWhl914UtdpP2EK
         Hlee5F5mkn2xVml7ulnEtWDzAiuxf/qTPBXxHBAIM/g9zJ05VsL7OWSr/yElrs9Mk2NC
         zZ/JPbnRE9BKRS9DW+tQaChXc69pqepVS0p3JpX7EV+hzZ9bVax/RHYeTlfVqKXcQqXH
         kEpA==
X-Forwarded-Encrypted: i=1; AL+hErFbCXcpYxU51wJrj9E/0ivanGj/vTBFgn2qxlRpCQ+Mw4UHWUJGhvDtiW31OJTEUfn7ir7YuYpyzqWj@vger.kernel.org
X-Gm-Message-State: AB4q+uE02dKLvIWt3KVbQLtfhWxfc3sfDcddO4V1NH+DAucRum9F8xd8
	dXeH7QfQjrExuzTqKoGm/eJzYYht4C6n8sywbdTXMUgd2L08lSWHq15X
X-Gm-Gg: AZFdTZfiM3iJSisFT9ZkNXQY6QOxHAh6Wz0omvI263Ovh7dZPkm0GbcEAfKJVmZtQ5C
	NRmHoXkVt668fZwYwGOyVsYUM40PP5zoJIABelZ1LnBqbuo+P0zMbsPpR+lMosopqjlhnt8PJpN
	jeRWYHfwQrDWl28sl765e5ZtJOOnbyE5l8PYdYlejPSxXUlkT1rJd70ucR+kuEFzGoeT9ofm38T
	Rs6m9QalsJdqgSpSnAVX/9qgUD0bools1Z/wPuMZ0nwHYGeT0+DFshq92WiRt2FzJ2yNq+pMB4o
	Po3kBEZMq8sMoxJvcj1Vdi4u8U/twaz24xUuFnXv5UEIa8NINymLzakeOX3L9cU8NrxQ5hqNWsM
	nV9ZWM8tmr6X0mtscNs8D32pSCv398+OQpeJY6GnF1JwelzUqO2/wuVvd6XxJU9hGvgj5Vvtvx7
	MK7eTvvoy4kV92hdvfXa2YnBnOFDAnGGnSpwiEn9W0pw6f7/8jVXtPQUtWpC7rZKlutjMu7FtnB
	GOpBompnShE+QmMMrGCQBwOntWdlQHz4L7tOEoR6DRoHRjuZsxUsd7HRmsCknRljpxvmIpjlWb7
	LfU9XNHwwIdYSCzvn4FE9VXgNi3v0xon1ECDKk2bfhszvWl5g+8EcrDvdxkC4hvpRlbD73uNAeO
	jCVv6f1q4o9HW
X-Received: by 2002:a05:693c:881b:10b0:381:6ac8:ef2e with SMTP id 5a478bee46e88-3875219ff2fmr4175506eec.25.1796452397883;
        Fri, 04 Dec 2026 22:33:17 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:17 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/9] scsi: csiostor: hold hw lock when issuing port stats mailbox command
Date: Fri,  4 Dec 2026 22:32:26 -0800
Message-Id: <20261205063229.2518424-7-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063229.2518424-1-praneethb2002@gmail.com>
References: <20261205063229.2518424-1-praneethb2002@gmail.com>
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

csio_get_phy_port_stats() calls csio_mb_issue() without holding
hw->lock. The comment above csio_mb_issue() says that the caller should
hold the hw lock, and the other mailbox users in the driver do. If
another thread uses the mailbox at the same time, the two commands can
interfere with each other. The path is reached through csio_get_stats()
from the fc_host statistics attributes in sysfs, which every user can
read.

Take hw->lock around the csio_mb_issue() call in
csio_get_phy_port_stats(). This matches the locking of the other sysfs
handlers in csio_attr.c. csio_mb_issue() polls with mdelay() instead of
sleeping, so it is safe to call under spin_lock_irq().

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: a3667aaed569 ("[SCSI] csiostor: Chelsio FCoE offload driver")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3 and
    checked against the source with Claude Opus 5.5. I reviewed the patch
    and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/scsi/csiostor/csio_lnode.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/csiostor/csio_lnode.c b/drivers/scsi/csiostor/csio_lnode.c
index 161973957976..7fef0882862f 100644
--- a/drivers/scsi/csiostor/csio_lnode.c
+++ b/drivers/scsi/csiostor/csio_lnode.c
@@ -1408,11 +1408,14 @@ csio_get_phy_port_stats(struct csio_hw *hw, uint8_t portid,
 			portparams.nstats = 4;
 		csio_fcoe_read_portparams_init_mb(hw, mbp, CSIO_MB_DEFAULT_TMO,
 							&portparams, NULL);
+		spin_lock_irq(&hw->lock);
 		if (csio_mb_issue(hw, mbp)) {
 			csio_err(hw, "Issue of FCoE port params failed!\n");
 			mempool_free(mbp, hw->mb_mempool);
+			spin_unlock_irq(&hw->lock);
 			return -EINVAL;
 		}
+		spin_unlock_irq(&hw->lock);
 		csio_mb_process_portparams_rsp(hw, mbp, &retval,
 						&portparams, port_stats);
 	}
-- 
2.25.1

