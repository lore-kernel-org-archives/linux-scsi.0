Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452401;
	b=bBVS51BuGs0uYq1b1NLZ1CcrY4ROdL4PaNMWpsar+IVMJX9Nq9i/IJ+liMq3JQqmx+iU
	 SPCu+ssusWe68kmjqtDH3FsNnjE2PqJcede0LVdMJOojEme6bAM5TZFWo4T4mqfvApxfT
	 qcI+M+ukBQhpgXrhkhkhxjGQ+ENeS/ygbG1pLL51SKu9MRMrqBzJU3CZzCnVPrqxMlrOd
	 sj2zq+yVBvaguUvupw5zB32Vh3f7/5BYJW9AxMFBh5bXyDNXyeuTx++09aXsaaKjj/ypW
	 sMq5Xkv102UeeEqLzyn0/NIDjlJBdm9Fy2uWUx6vxG3QENqI+4DDw5D6Pny1k+grRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CK0jKg9IJ5dAAXqDkdTf9AHdqPxpMKCdzHO9W13pO4s=;
	b=vvUBz7WKVULwFitU0IOJhF0rv9H41ny+e8l3hMFciNAYCZi1nWsrIcCx3zocr+XwQXmG
	 noXyRTkrUcfeH9yuG8k4Aw3rOmvUZxdC8LmnC05IK8lidIR6NJWl4TXtkALOxN3xUcywt
	 mMmjQY7mTS6Frbl1+vfFBapPVq8M+P9i4t2iaAY3eD2HbEUg6r/uyiXOGjXyuhLgU2e+T
	 HSyCoo03zNKUA9qeLejFe0/R3DdzAOFR28qmXjdp2XB7mp4sCJMk9IfH1xHmOc3XrtvmU
	 7dRdMO97s6Pitv9cSEQqBLuFpw3xLHBRkKB76Wf7Kq1VTA4vKIOYTDKFdrNHcebtXGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svVAYAd7;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BA160A3830
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 06:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BA160A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svVAYAd7
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so3876941c88.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 22:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452401; x=1797057201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CK0jKg9IJ5dAAXqDkdTf9AHdqPxpMKCdzHO9W13pO4s=;
        b=svVAYAd7vmc++W3Akmg6CI2vkD/gAouZjbO49QBkyi4YW/yTqzHBv1PQ3WHz/+p36A
         tbBEio7xP9Eatm/XgA378dZSvdDUhCuvDiRYH3pvHpA0tgyNe/tjkVvYD+wQRfXi+Uim
         KYoPmJ0pPOyIYyKHRj5ZbROvmBO0doUjTzLwslZNm3NS7gMdcqLP5maKYyVqJsu5FtMm
         YJiBWGr30L3dRUbDZAZQ1cjrtJzGmYBZSFKmXj3MxcC4XyQcnR0y/e4jRT6F8pmsUh8Z
         tUgDmmsPw5YLMniLmjnRrpDE5iJw+pR8cf/cxQybiY/T51O+fCMt2TQ00/Y4D/z21CxQ
         n6fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452401; x=1797057201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK0jKg9IJ5dAAXqDkdTf9AHdqPxpMKCdzHO9W13pO4s=;
        b=O7CgkJLq7p6s489BebNH7TS6Jll7PXNPS8cwjWZm91PxQXbC4mJNDHdWZT/jzuEvyR
         W8MD3WPb2Tk0MZ5vmZaZ1c/rxm1ZB32bAjA/WgbY308odKzv6K1MIAQe1J3sC0H9uC6U
         Z3jWcjY0i77S1yoHiIZ1xK+HdjbR85L6/hFQgERKtt3T326OzQW2Tua1cCd5cZvSSJOC
         9mDhSZ6Il0fwolej3RZnkCYLP6RY9FJFJ4ec+jnG3sD01wktEUQdRBVd0zo7G/P8mbM5
         fLlUEth84YUdFwbe4IQstgbNakPOu510XI9najl2gxLxojoNSAvTb/duQ5TtJus4I2Cv
         +WZA==
X-Forwarded-Encrypted: i=1; AL+hErG00DkrBM0DwUtUcZHgD9yL42ecnmnnFwsY7XOdSupdGZrSnDSXOJJ7M932qvqVx0UD/tAcNna5WVvt@vger.kernel.org
X-Gm-Message-State: AB4q+uGXtW5F3M5vfw3pbIWPRzi/U+wAoDtOv3sfXDr7Nlm/IXuDm6jO
	ikrcIUzwrxFoIsEGvzQ/5DDk91ZTcGioRXUFulqtbpgjcMgZr70UnMt/
X-Gm-Gg: AZFdTZeVrUHLLamRcOxEmRnvhiXcJPl6iIMchVRH57BU56wLm7o+xTn4g7P36iL9jtN
	baDHua7etD5c59b0Xq9anSvO3DLNfh4sVghmPIMsVjk0EE9eqpxXda9RYt2Ts+Mq5vgUQTTCYSo
	gNZeSMyqEopGV5JkePr/1+g73Ilwb2EuqUy+gYhVRu3bifX886Odk6eV5ILDNg2qzvyF2qcC6w6
	ULQEWhnjmhcLk71+99HMz7GPEDEksVBQc8VxYqGrYtbbmTar2xatP19ChZgsxeO0ETFSNuBcXVs
	+PCt2saTqE0uoHBsSGEW9Cz8uO/1FLMX5aqpQojJOnaGa3HsA183o832ZCnHOIEkCvjJm8LGuQF
	ZJ1qWknIkVjS72CTiEamhFXLtk1wNd1Lwp3PfVXbGzEzU+G1TzewGBYlJdDzpoNqaluJppXgMdc
	tPkBGv3WYjrTP/03OQTk0UaE9wasJyLYRyxflbPaFCR4uriRvtyn8RxdTqB7rJ1EA+SEO93PQWb
	Z0VPNibtOmVK2k6H63sYcngWAGZEOoyrYgkpMTKnulQtgZOwypUtKtZ94cDkLXSO6F1G4e1TD/1
	0qqCgU4+GLOqnpAl04ThCLgm1lNsm1hJhMThEcKchieEN375DhMZbtiWss+y8U9cfuI=
X-Received: by 2002:a05:7300:d704:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38752105afbmr6362828eec.17.1796452400643;
        Fri, 04 Dec 2026 22:33:20 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm14612341eec.15.2026.12.04.22.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:33:20 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 9/9] scsi: target: core: Fix PRgeneration race in REGISTER AND MOVE
Date: Fri,  4 Dec 2026 22:32:29 -0800
Message-Id: <20261205063229.2518424-10-praneethb2002@gmail.com>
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

__core_scsi3_add_registration() increments dev->t10_pr.pr_generation
with no lock held when it runs for a REGISTER AND MOVE. The old comment
says dev_reservation_lock is already held in that case. That is not
true. core_scsi3_emulate_pro_register_and_move() drops the lock before
calling core_scsi3_alloc_registration() because the allocation can
sleep. It only takes it back afterwards.

The unlocked increment can race with core_scsi3_pr_generation(), which
updates the same counter under dev_reservation_lock for a plain
REGISTER. Both updates can read the same value and one increment is
lost. READ KEYS then reports an incorrect PRgeneration. The effect is
functional only and it takes a remote initiator to trigger it.

Always take the generation from core_scsi3_pr_generation() and drop the
register_move special case along with the stale comment. No caller of
__core_scsi3_add_registration() holds dev_reservation_lock here. The
register_move=0 path in the same function already calls
core_scsi3_pr_generation() in this spot, so taking the lock cannot
deadlock.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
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
    reproducer. I did not write a reproducer.

 drivers/target/target_core_pr.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0f2ff9d42150..3283fa5ee298 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -1095,15 +1095,8 @@ static void __core_scsi3_add_registration(
 	/*
 	 * Increment PRgeneration counter for struct se_device upon a successful
 	 * REGISTER, see spc4r17 section 6.3.2 READ_KEYS service action
-	 *
-	 * Also, when register_move = 1 for PROUT REGISTER_AND_MOVE service
-	 * action, the struct se_device->dev_reservation_lock will already be held,
-	 * so we do not call core_scsi3_pr_generation() which grabs the lock
-	 * for the REGISTER.
 	 */
-	pr_reg->pr_res_generation = (register_move) ?
-			dev->t10_pr.pr_generation++ :
-			core_scsi3_pr_generation(dev);
+	pr_reg->pr_res_generation = core_scsi3_pr_generation(dev);
 
 	spin_lock(&pr_tmpl->registration_lock);
 	list_add_tail(&pr_reg->pr_reg_list, &pr_tmpl->registration_list);
-- 
2.25.1

