Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236553;
	b=rxMYZ1bXsZuuBMnHC/5WdYOv51Q9pJYp3yigfW1jJjt8rTzdzDYdmL1Lq21lnhnY90Ex
	 soKO7T4pIDzP0Ncdf4uN+BC7j4NIbq8MKUnNIR+BJz/I2g/nmOlpfcteAnsl6M7xqGx11
	 lOk5AjXMUKdCq0/He2+Wt23+hWW2xrKJBhVn6qMcQCjPdPVTfHJXtDwq/pnJ1NJRuWWg+
	 jcw1QB+0V45Ixiq1ED+5h+ygN7Lh58YtiMdXMLveyc3aI9cpmdsTO42hLDCvQslo9kULS
	 kJalSNAoZZ7GRGZEgApHeuztFsVCmG7m5pQwwHx+QPnI4k32T4EdXW9Pw0mcJexQweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236553;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Cc:From:X-Mailer:
	 X-Lms-Return-Path:Subject:Message-Id:Mime-Version:X-Original-From:
	 Content-Type:To:Date:Content-Transfer-Encoding:References;
	bh=HvWbg/lmjfmrUfctEgktzTz2tjrVe5rqjmcJNcUzNIg=;
	b=XUKtMH1q4VXkOyGrgbMeWwvT7MhNdB5eCvEt0ZWUDB69b4uBPnw7CeBPTbpU8P8uuF/X
	 wZFQJ6xuxn0SX51uR9m3sb4esf4yOAJp2kitQeXiIHoYmxYtnQo1n49KrWPfGCkaI/8xs
	 lngAbqB6gvpDzg0w9IPM+XCdVk3sHOtOAcO3zD388mzBvtkjBDBNeOV3xz7H1GTNB+UXA
	 tbk6rWQiNAZ9QfFObdM1a6CvFftvqZ7txzTaLa2RT+SpQMB9XwPLsUPA9O4rz7kqSUgf8
	 bvgOH5hCvuX5nypdbckEeUpGx/6oLL00qP/9YX1+2GsvBR0C8BDpB3eseGfwE65sZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZtfU6gBe;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07593606A329
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07593606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ZtfU6gBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797236548; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=HvWbg/lmjfmrUfctEgktzTz2tjrVe5rqjmcJNcUzNIg=;
 b=ZtfU6gBegCnzx6G0AqWJJpJwkTwU3gd/3tnvOJHA38luboMLM9w4BIhupFLEh19oVHt2n1
 Wk/GfBMSfB8h3KBtuzhmxbych2648KxTS1n98rWi1nAKd4ffxix3p2yGa05ZBjzqHbTwP3
 lAxd7f7bbkorRcbgbmo+cVOvCt3GwbI6r4xNtG0Gj9F7abMxr+D8EBmbYtyIa+SDmDMAWE
 kZoeqLxvCTpI8/i+36fenQhp0Krpi+/B4El4RV/7YHpZRLkNy6/iisAxoGA1PvmbG4Ller
 nZ57d6mRmxbk1YjJ/bgAl356jK8jGIxE5dsHgbJmfH7okVBdKED8a8lycz7ECg==
In-Reply-To: <20261214080807.1646-1-jiacheng.98@bytedance.com>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, <linux-kernel@vger.kernel.org>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b1fa741+09c08b+vger.kernel.org+jiacheng.98@bytedance.com>
Subject: [PATCH v1] scsi: sd: validate mode data before MODE SELECT
Message-Id: <20261214082207.71688-1-jiacheng.98@bytedance.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-scsi@vger.kernel.org>
Date: Mon, 14 Dec 2026 16:22:07 +0800
Content-Transfer-Encoding: 7bit
References: <20261214080807.1646-1-jiacheng.98@bytedance.com>

cache_type_store() uses a 64-byte stack buffer for MODE SENSE data. It
limits the MODE SELECT payload length to the buffer size, but calculates
the payload pointer independently from the mode header and block
descriptor lengths.

A malformed MODE SENSE(6) response with a length of 68 bytes, a
four-byte header, and no block descriptor makes the current code pass
64 bytes from buffer + 4 to scsi_mode_select(). This reads four bytes
past the end of the stack buffer.

Bound the reported mode-data length by the size of the local buffer, and
validate the header and block descriptor lengths against the remaining
space before calculating the payload pointer. Reject responses that do
not contain the cache mode-page fields instead of reading beyond the
buffer.

Fixes: 6bdaa1f17dd3 ("[SCSI] allow displaying and setting of cache type via sysfs")
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>

---
 drivers/scsi/sd.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index dc45df819c426a01615eeaf8ee23a3c6094bbf7c..9291e794f8ad170dfd1774b546b56ae0b763f4d1 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -227,6 +227,7 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	char *buffer_data;
 	struct scsi_mode_data data;
 	struct scsi_sense_hdr sshdr;
+	size_t avail, offset;
 	static const char temp[] = "temporary ";
 	int len, ret;
 
@@ -268,10 +269,22 @@ cache_type_store(struct device *dev, struct device_attribute *attr,
 	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
 			    sdkp->max_retries, &data, NULL))
 		return -EINVAL;
-	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
-		  data.block_descriptor_length);
-	buffer_data = buffer + data.header_length +
-		data.block_descriptor_length;
+	avail = min_t(size_t, data.length, sizeof(buffer));
+	if (data.header_length > avail)
+		return -EINVAL;
+
+	offset = data.header_length;
+	avail -= data.header_length;
+	if (data.block_descriptor_length > avail)
+		return -EINVAL;
+
+	offset += data.block_descriptor_length;
+	avail -= data.block_descriptor_length;
+	if (avail < 3)
+		return -EINVAL;
+
+	buffer_data = buffer + offset;
+	len = avail;
 	buffer_data[2] &= ~0x05;
 	buffer_data[2] |= wce << 2 | rcd;
 	sp = buffer_data[0] & 0x80 ? 1 : 0;

-- 
2.47.0
