Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235729;
	b=ow19+SBABezB8ZtdZWdhtAYBrCOOVTZU66BYYqYXbkk+1eh4c/78d23MylRCBsMuOTLF
	 v4JmboF3S+iTg6kvAm29Uqrx6Tejbphixbldb/v6DOMtQuKRNHO8ytsyrucXhzcb+tjfh
	 Pdf0WOUaoXiHBu7qeH4U8FXVLOSbZ1wTfh2Cc8deRZXNEqrl6h5YrGjHQmKuVQ9K2RETJ
	 4rhFTAg6g5VWZAIaK5z5AKlcQ+BHIohPa88L4blIvazEWeux+N/Uwzg4AxtBUxlHHGRO2
	 3EG5T88rTL4ZeFKwMZoMnIt+ZjR0AHx+gnGiePxbVXzjaowJv0LoxM/616oM7FUgzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235729;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Subject:X-Mailer:
	 Content-Transfer-Encoding:X-Original-From:To:Cc:Mime-Version:From:
	 X-Lms-Return-Path:Date:Message-Id;
	bh=fL+aknpHMXGiAUWLSXGBBmHUKXW46MXBdlJwug1owAI=;
	b=wjaUxAaX42NqYSu2tR1y3pJrb5qNSzNjYm0raWj4RHN+vry5qYSXeu2SUmey7xoAYrOA
	 JLZ1nvze2xu69PzifOKFxsZEAoltMjFHN8LmmZnBuVyteOdAUznnLszx5kqTtpgfPHnNz
	 c6XkXcVeq1UxAMPBdpGSx8G5Gfge4sEqp/MLfpsFk+LDj0nHnymjFZB8lZk1iiT1vGLND
	 fXNUgtghMgbkqXAJ2SidZAlCRfZgJIfBCp5xI7xvEPmbMKS6Lvjwxrz1b60UmcpUbbohT
	 uvDNrRO62B3pbny0vE9qv1mZTajjgq52RmBY3CtXbdKBHD2Emtng9FGUhWLV+hOb0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ikwDa5hV;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465B0606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ikwDa5hV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797235723; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=fL+aknpHMXGiAUWLSXGBBmHUKXW46MXBdlJwug1owAI=;
 b=ikwDa5hV0i2G4m22W1VS7G46jUN9s/Fqkjw3hQzeNb7jcMWxQQrlD1esbKuQ3XwcPf9bVE
 3v3QgOUqgTjgTNoPA+1mcyOyq1HGCXnrc8SaDpJn5q3EnW8fZBRkl7DuXX4FDr/d185eu/
 plSia/puMkflsEgZmSLN9WPOEpMu6hOH4mWmby5P+Rj8wgoVwTICMOfRz480nM7IJnD1vM
 FxlhKOFtBTaU6QWTuKtj9niYrG2E9FZ2bY5Bu4cH6r5p5kwO5gF8hGMnQstmt6joP92JI+
 8unwfh/GRh7WWRBjpnAS8JKJpRqEm0IqKN1sWRVkJBokD34FVDkge+PPFPYqWw==
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH] scsi: sd: validate mode data before MODE SELECT
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
To: <linux-scsi@vger.kernel.org>
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Lms-Return-Path: <lba+26b1fa40a+1cbc8c+vger.kernel.org+jiacheng.98@bytedance.com>
Date: Mon, 14 Dec 2026 16:08:07 +0800
Message-Id: <20261214080807.1646-1-jiacheng.98@bytedance.com>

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
