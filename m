Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798434210;
	b=Pwv3t+S3u1IgIkHziWf8G7WU9C+JMZnRPs2w5DYY4XrTz5b9PVtkOuFxZ8Lwix+QIWrn
	 GWQ7OgNdpNzNj9DksF4QCg9Z00phfOwCbvWBR1QOzT9H1CQvGspw5Z8Il3LPnjltecfD7
	 sCMW/XzxirTIw1LdCrHqsvXATBF/rxPdSauLoqGMaMY1rAE04zQ10kzQQfJE5dF8IGWQm
	 XXn8X4p4XRaclWtVxCOZl6nWaN9Ck15M2NayUdYi7g+8yBp4egTZ5CPQy3aLUz1hYWigN
	 0Ij9O8ReEYiIt6zTQs9RsHrnfakoa86K2DKQB4UoHsEM5ZB7K7sgPHL2ktlbLMGJ3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798434210;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n83prgs6b/6wecHAeLHZ4zRnRrSqZmuB7AHmVzGBv8w=;
	b=HP2udXc9bgznQxqOIGqmChDrlZYNLAzPsgeugu1uY4HMOZAIel/beSJAe0dDd1Ta8EJX
	 +d03AS8i6hiC124aiG3HpeUwfRpM3Kf+360xGbhPAl3wMKq2RXXEs5bmTOGcygplm4inM
	 x0DRVrErECAswB3ytgAlmZukGA0s9nHlkGcEQN28YoOyp40HbuH9MgLKAHoJ8GzAMnHPw
	 MG6gqeRr3FKl9b4H8iQPLsoZ4k0Q61YcKKsY9rNnDoCA9lWN2KcpdpVy0wTreAPpISxKb
	 SN1ZVzcC2k9OJnWql6rI5S95u3YkFhspfXg2g7TGIvUFCjhRnlujtFA2wqHEIi8keuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OMS4y+UU;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5636606A31F;
	Mon, 28 Dec 2026 05:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5636606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OMS4y+UU
Received: by linux.microsoft.com (Postfix, from userid 1134)
	id 3B2CE20B7166; Sun, 27 Dec 2026 21:03:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3B2CE20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798434206;
	bh=n83prgs6b/6wecHAeLHZ4zRnRrSqZmuB7AHmVzGBv8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OMS4y+UUWWYR06dVE5kbJdu92OfPVnn2wLJ47ZSJz5KNaWT7UtrGca+Zgigxvxt4S
	 0QNxKVeyJDi+sBJxjEb9ezMsfqqA/gWBl9pzvbYBSFqS0AIDW+deSXn9JeTWMdz94L
	 xZ9SxlDHa8fJaruURd+cITSlCeQOXtcvHCi7aa/c=
From: Shradha Gupta <shradhagupta@linux.microsoft.com>
To: Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Shradha Gupta <shradhagupta@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 1/2] Drivers: hv: vmbus: Prevent overflow of ring buffer write size
Date: Sun, 27 Dec 2026 21:03:21 -0800
Message-ID: <20261228050324.1017407-1-shradhagupta@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
References: <20261228050307.1016431-1-shradhagupta@linux.microsoft.com>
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
can wrap the total to a small value. This can cause the free-space
check to pass even when the ring cannot accommodate the data.

Check the total here with check_add_overflow() and return -EINVAL if
it does not fit in a u32.

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Co-developed-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Signed-off-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
---
 drivers/hv/ring_buffer.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hv/ring_buffer.c b/drivers/hv/ring_buffer.c
index d8b085dfdb46..5d8c29b739f7 100644
--- a/drivers/hv/ring_buffer.c
+++ b/drivers/hv/ring_buffer.c
@@ -19,6 +19,7 @@
 #include <linux/prefetch.h>
 #include <linux/io.h>
 #include <linux/export.h>
+#include <linux/overflow.h>
 #include <asm/mshyperv.h>
 
 #include "hyperv_vmbus.h"
@@ -253,8 +254,11 @@ int hv_ringbuffer_write(struct vmbus_channel *channel,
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

