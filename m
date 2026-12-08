Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710364;
	b=N14K20id3kCpH23k86r4rcxMGDmzNm2p5duxFalMo1xQZIxTBdm7Ag2dOeS4Y6OTvoNO
	 MaSR1n//+YF793w4e/m4P0x5Xrg9QaBJQ5IFsnT1wDBQneNbUivdVIQfnyoVXeM8tunU4
	 0BaA77CrQSkSTdo1Q0eywJ6G54V4sPfSgWhc53Blr35S43cBwcGcb0cFFgKh5CAUhwNAE
	 PibnSJRtiXTKz7Dq6lbVkl5Hd27u7hT8dHWHTZa1NY8ivH6pujPnTZpveAGLNVWRetP0X
	 92dPo8mv9F3XrpqppWowXmhh4xD6v7+M5i6/B7limzQbw/v6wlhpu/tyiXE3BYlWdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710364;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uFpeXe4XQ5xKdTmxybFrtpQYdk44ivPM1m1iDFtARGE=;
	b=0terE8bPh94wwe0Gh7SH6CVI/MrwzTR1zCFUDP2TDhduwu0XBZWo3WIXStkQ5MjPnkDV
	 jxv3ZWczZR6dVSNZzwZ2ZgZh+ZLW6fZ9B7uAxBv6ua5ODnGUDLr2mlP2ngwLywYQjB9Jg
	 bEtP7Zk8EJBaaXpx3F6OKAUi3TKs18U0y2/sMqDaLSlwITsAZLJb34FSk2NgNmzgTsbI+
	 DJ0AMZQe/xPG3HbwdT0lcbLBtlrCC4hpuOIwVJn31HgPJ6TLR1KN9CkZqkY4Snc8ZOF6G
	 e30MdXbk978zta1iIU2BWU43CZOJspmpqHq0vAmd6gx2ByGaiPP870ogUJg8nV4uczA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dOuJ7vRz;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CF9A606A31D;
	Tue,  8 Dec 2026 06:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dOuJ7vRz
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id DBD3120B717A; Mon,  7 Dec 2026 22:12:41 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DBD3120B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796710361;
	bh=uFpeXe4XQ5xKdTmxybFrtpQYdk44ivPM1m1iDFtARGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dOuJ7vRzb/i1z1SpTxnxWt2ZhbE0DevziRLLDSBBOGIhZ4m1CX5w+/M68Ng9LHSMj
	 lDIJEU5pVEoTtaD2cyFwyOLf+6Ox3kcjGQEoZUocI0km8vComYtCiYflUI56+1j12p
	 zaobOHsN5c96wD8LLoSSJFwoRZkFDuINpQ6MqEtY=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: "K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 1/2] Drivers: hv: vmbus: Prevent overflow of ring buffer write size
Date: Mon,  7 Dec 2026 22:12:36 -0800
Message-ID: <20261208061240.755167-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
References: <20261208061221.755016-1-shradhagupta@linux.microsoft.com>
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

hv_ringbuffer_write() sums the caller-supplied kvec lengths into a u32
and compares the total with the free space in the outbound ring. The
kvec lengths are size_t and the sum is not checked, so a large length
can wrap the total to a small value. The free-space check then passes
and the copy loop writes past the end of the ring.

No in-tree caller passes such lengths, but hv_ringbuffer_write() is the
single path through which all outbound VMBus data is copied and should
not rely on its callers for memory safety. Compute the total with
check_add_overflow() and return -EINVAL if it does not fit in a u32.

Fixes: 011a7c3cc3aa ("Drivers: hv: vmbus: Cleanup the packet send path")
Cc: stable@vger.kernel.org
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
---
 drivers/hv/ring_buffer.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hv/ring_buffer.c b/drivers/hv/ring_buffer.c
index 592a9601faaa..7bde90796908 100644
--- a/drivers/hv/ring_buffer.c
+++ b/drivers/hv/ring_buffer.c
@@ -19,6 +19,7 @@
 #include <linux/prefetch.h>
 #include <linux/io.h>
 #include <linux/export.h>
+#include <linux/overflow.h>
 #include <asm/mshyperv.h>
 
 #include "hyperv_vmbus.h"
@@ -290,8 +291,11 @@ int hv_ringbuffer_write(struct vmbus_channel *channel,
 	if (channel->rescind)
 		return -ENODEV;
 
-	for (i = 0; i < kv_count; i++)
-		totalbytes_towrite += kv_list[i].iov_len;
+	for (i = 0; i < kv_count; i++) {
+		if (check_add_overflow(totalbytes_towrite, kv_list[i].iov_len,
+				       &totalbytes_towrite))
+			return -EINVAL;
+	}
 
 	spin_lock_irqsave(&outring_info->ring_lock, flags);
 
-- 
2.43.0

