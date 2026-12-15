Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=UdyNH0YPevo6hlaXp2c6GqERGvC1oI9/CWOAWaDsT00TtZGHR04k6qwDQvbD4hrZAFBl
	 CQaCmfrxSqANb1Y7KOjfdEX6QRBQuHIx41wyghYm3FSulACObxAu3f8oasv1XkDigqJ48
	 vk9iJbIXtFAlV+4enrhyPkzFRZEs7YrzmNr2KezxLw67QUtM7S3fgUEjJ7MGlQsuMTqH9
	 jF/9W1O7ftZ2GgkgZNq0CdnnfWosggSH2bm8sO1Fa0mrMXXE4fhOweAsRKeGLo1IV0v1Y
	 J5MylFXYvFxQxS9lB6DkhfubbxGfghaRflq/uxAQpAv93Ytqrx1QVl1l0+hzGAawwVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Orh50tci905nPfJ+/DWlHSpLLRYUSHomx2RfwDHknhs=;
	b=jGf14nDygcXtmM4j1vnXz2EznaJgxcOwakbUlUIxMG9ysW0/QdM58h067Vg/prBheEGf
	 40JT1ZfowR3qjhMI22Oz9dC3bTeYvdhNqg55tzENEeTpjgSsClHfEEmdH2CC03ROFg1D6
	 8oWJQO7aCN5ucmIds2LmhRUoaSFP5reXvKeReHAi9J9ZFq0sRg5+H322iD4rqVeJo5v4z
	 3xEoFg8EagLSHsSmDYI7ESxtz4LtAIEsm33iWa9UMNrsh5gFZ0W64mxtbqnM3VXxPEye7
	 W1rCxMGEoDxY3uJkUQYl00/M/BPe4Hmzq37mBDzjTs6QM++5xaVVVFr52qWesqrGM3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gVNFmN+x;
	arc=none smtp.remote-ip=91.218.175.85
Received: from mta0.migadu.com (out-85.mta0.migadu.com [91.218.175.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46073606A33F
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 09:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46073606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gVNFmN+x
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JygqFQm5v/MuS+6kPhYojO5jqEi0HBaMP0UPYEcsdCI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797326774; v=1; x=1797931574;
 b=gVNFmN+xu1i9E12POVsTdZzoA4ECCLNk1potldeojDDyqXPM3rpl8GHo64POWuPFoqvxap1X
 bE8MF2Fsg5UBx0nCt5sjNFtMtpuDsxRX4WCTQzBNO7cZuG69dvO3Li6Yev4YNdCbkeEWNY+IspU
 4s8qEqeMZDZZDdzjHW5kEJ/M=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 2dc1df457362bda8;
	Tue, 15 Dec 2026 09:26:14 +0000
X-Mizu-Trace-ID: 2dc1df457362bda8
X-Migadu-Flow: FLOW_OUT
From: John Garry <john.garry@linux.dev>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	John Garry <john.garry@linux.dev>
Subject: [PATCH v2] scsi: sd: Drop signedness checks on freeing disk index
Date: Tue, 15 Dec 2026 09:26:01 +0000
Message-ID: <20261215092601.13997-1-john.garry@linux.dev>
X-Mailer: git-send-email 2.43.0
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

Normally the SCSI disk index is held in scsi_disk.index. However for
native multipath support, the SCSI disk index is held in
sd_mpath_disk.disk_index. In addition, there the scsi_disk.index is
assigned to -1 to indicate that no index has been assigned per scsi_disk.

In the teardown paths, before calling ida_free(scsi_disk.index), the value
is checked for >= 0 (before proceeding). However scsi_disk.index is an u32,
so this check always passes.

Since ida_free() can handle an index of -1U, just drops the checks.

Signed-off-by: John Garry <john.garry@linux.dev>
---
Diff to v1:
- comment on how ida_free() handles -1U (James)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index b87014a8de72..c9bae8e881ae 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -835,8 +835,8 @@ static void scsi_disk_release(struct device *dev)
 {
 	struct scsi_disk *sdkp = to_scsi_disk(dev);
 
-	if (sdkp->index >= 0)
-		ida_free(&sd_index_ida, sdkp->index);
+	/* An index of -1U means a multipath disk, which ida_free() ignores */
+	ida_free(&sd_index_ida, sdkp->index);
 	put_device(&sdkp->device->sdev_gendev);
 	free_opal_dev(sdkp->opal_dev);
 
@@ -4698,8 +4698,8 @@ static int sd_probe(struct scsi_device *sdp)
 	return 0;
 
  out_free_index:
-	if (index >= 0)
-		ida_free(&sd_index_ida, index);
+	/* ida_free() ignores initial index of -1 */
+	ida_free(&sd_index_ida, index);
  out_put:
 	put_disk(gd);
  out_free:
-- 
2.43.0

