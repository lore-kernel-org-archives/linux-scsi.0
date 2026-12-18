Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576648;
	b=f0jMlwfZC+hH+pd47b1MWl4Z6wFUqewhmMSIvYjMz/2R6HdGtSe4kJ0bW4fFsvDZpwjB
	 2cpZz1g1KAC+4EwJU0dGFqEBIm0othpY28UWeFUorH2fcSl1yAQqBkcUvYfWLhR4JM8N9
	 5ZPmuUtVKvnk7q2Pb6f0AwPLHJNmdVYRUWJc1o985xJ4gc9IRl3XhOyHKYk+FKT71skN6
	 eKvPM9Z4aAQ6u/9yySN9VCglqARj9+TchjQXPgeOBXU9U7pgZWaexAT6/G2UOAIg9eVo6
	 hwCYfDiN470YRrBoEizIElVe7du1SAXeX2646JYc5v+l26fuVC5utOHpXwPgKKm61jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oyyWLtDpIv0qf1w84Ji0Dp1gJtYAQtkYJLOy+jQc3HI=;
	b=P+GnOusLNMEyxNpbHtKd1ut3HpXRVLQCV3Cqx++Rqz99gw1KgeB+8s5QmRPGyDVqWbUu
	 xAWJjSRxz3gTb+oe2lW1UJKLaWmL4WTBlZbJCg3Dn/7NPnoEogl8baT1uiWDlK9emLSyy
	 HD6N8JSaXXQnavrQC75ZbIumOJMqgcEMHS6OL3spS4BlHtOKxCiqo8LTwAzXQGRf7T1QF
	 3l6rqiy+STmatPLGVPgRR93JuIL9VVd3Vb01J00tnfMKfzY+LwCyJsNOyoMX/MnS0X1GN
	 8ScZ/ZtZ3bBvWR4Ct0NBCkWD0fZPPEuEP0OcQuVMUqxCvoztL6wXixif5IsSNmDCYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GATyzkjG;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF595606A32F
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 06:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF595606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GATyzkjG
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so16576757b3.2
        for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 22:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576647; x=1798181447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oyyWLtDpIv0qf1w84Ji0Dp1gJtYAQtkYJLOy+jQc3HI=;
        b=GATyzkjGihX+SLcWFR5CFAEq+kXjTbApagjoHfo0U0SrXSRpDQ4v9A8+oo57S9VrYp
         azBPNTIg3ZIbzWFEWx1N8sH6TVBy05bV946aN43FnmAk9GAxSkR3/xcryx4FW0thYnsY
         TMqy8etQ6o+A4hQRFnncCL6PNR+prl57AcjFsn3tWpYB/ibsflIEOaZJpOgg4Uemc7I9
         2WNBPq62Ncb81WMzPJ0sxzQINAXjmb1BZJMKsfdo+h8KcI2aobTw3RwGUXeQDBr+sZje
         n8l72Z99cVXp3Hejx719RFhcMLjmvYllLjYhB2rsepZWEmRYQ6WWNflJ+q9VGq87wfhF
         KUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576647; x=1798181447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oyyWLtDpIv0qf1w84Ji0Dp1gJtYAQtkYJLOy+jQc3HI=;
        b=x4IzVw03aCBNTLLgbRwx2LCPOXzU4ogIthEpP5Li6H//JvTzy/XJSqezT/onCG0qL7
         8qrroe8cjuvsEf7K2RR/Rjnx6CHlDHf11YLg1IQNdGdNq0odjd32/WSrJ1rR+f2KhDYH
         fIL1bGMBUfTMF3rs27sAh87zLA/yxdu88p4ZkwkSPmfHc85gugSlEssWO0bdwUha3i6c
         373r+RHk99bOsFzAa0MS59sYcsthYPA2Tjnr2l8xj6FfC0qDhGCnav92oqjhn31JsCUL
         Cti2UMQ3OHD4kHoSKqXGXKluPfZi1QIps+DZJysRhwK069tzgezM+jXHshguTymz8Kij
         UJqg==
X-Gm-Message-State: AB4q+uGJgg+zxOLLlNHX6KGZYaylRjwbM3ZQyxNEJ2MstFOCRUfW1N1w
	71s3Hd8vsM2R9IbxR+XF2bGoQF+NbPPYCPHqHrz9I0Y07SlMjtBwpSZ+
X-Gm-Gg: AZFdTZd/R54AY/1deHygwWyDhcgwpoAWPQ37SkTL4OtUo5232P335LnBZwzpErrHjOc
	KZtrdvHyQF/kgV9RB1lX4qVJbQZMdryrKIzReubwbrgF4tqQFMCFvmw3aFSosylLXAbyjX9WpRu
	JH6OB/jALGwGyCGpBnrZoYBP9P5ygol6glqTMkYA0sgHq7te8yMVS+I6SwvmWIiIsavkmkWvsjM
	Kb7zwGtv/mwjAWzMi1VQikhbCjNOBFOj/64x0mwENn+0SVyY397DY5mEtCUUq6hzT2cJhzJu+V6
	dEh4vuLkDPx+MbiS2NVSfyn9S3JTABHtZiH1JUF8ndskjXaFuC/NuGacl4CS6Yy2eqC0ZVk5s23
	ascz+jwLc9dZ4eGNCg2p7jqeILIRUDcswf2ZM8rsnyL59HZHrNyzIu0dBmu2Xoz3d4oOod66i1l
	1vaM0kPFK+Iu2wHBZJrCIbLhXFPpkCj5KgcGl33WFohGdKqHPqgollp3jOmM8POiYp+BbWW3JZs
	vK54MXELQAZuL177E+gduHOGlmSjC+lLQF2qRx71Lg/Ax9ONWEmCCaIw/B2vmCw9x6JT2/+poTt
	n/ZGBmSjYA+uSRSlkIBBe/tXCVRFo9hCNjAv0RyK8iOapD5TFSsHx6tgxByU4Vs=
X-Received: by 2002:a05:690c:388:b0:8b7:ca68:899b with SMTP id 00721157ae682-8b7d8a0c6afmr20728567b3.56.1797576646680;
        Thu, 17 Dec 2026 22:50:46 -0800 (PST)
Received: from tux ([2601:7c0:c37c:5b10::b82a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482551sm50264807b3.38.2026.12.17.22.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:50:46 -0800 (PST)
From: Ethan Tidmore <ethantidmore06@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	John Garry <john.garry@linux.dev>
Cc: linux-scsi@vger.kernel.org,
	Ethan Tidmore <ethantidmore06@gmail.com>
Subject: [PATCH] scsi: sd: Remove always true condition
Date: Fri, 18 Dec 2026 00:50:14 -0600
Message-ID: <20261218065014.60944-1-ethantidmore06@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The condition (sdkp->index >= 0) is always going to be true because
sdkp->index is an unsigned integer.

Smatch warning:
drivers/scsi/sd.c:838 scsi_disk_release() warn:
always true condition '(sdkp->index >= 0) => (0-u32max >= 0)'

Fixes: 61c0f60eeec85 ("scsi: sd: support multipath disk")
Signed-off-by: Ethan Tidmore <ethantidmore06@gmail.com>
---
 drivers/scsi/sd.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index 92e20b2d72c1..b8b80e49f243 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -835,8 +835,7 @@ static void scsi_disk_release(struct device *dev)
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 
-	if (sdkp->index >= 0)
-		ida_free(&sd_index_ida, sdkp->index);
+	ida_free(&sd_index_ida, sdkp->index);
 	put_device(&sdkp->device->sdev_gendev);
 	free_opal_dev(sdkp->opal_dev);
 
-- 
Thanks,
ET
https://github.com/sponsors/ethantidmore

