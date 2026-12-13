Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185585;
	b=Uh5yZghnSCUbe5W6XzHNgQ9ZB+96A7SP5jpdUDNTrrGinrj5ZZgqwUepwust0X3jmz5T
	 FvnG3M6zYfnRoiH3tAKRH3fsFEzF+jdFR1mrUKjAMCN/Nvmgfw1LxwXtqOnh7rZh18GEG
	 MRUpzVP0hDA2t90JjB9Vfy+1PWrdxPcKflgvp+n5KuAW4Q/ha12oINqbT0hedxBdOp8el
	 fU8ie8Hbl/u9UVdNe5Eod9xJ/gzj78Cq7pb+CO+FN9vi4Kja+KhYGsCYSfnTVM7Tsi53g
	 WYmuZW6ElpsFZOMz8pN8UVPozagqmtwh28xs3UwAcPNm1/CVFEI5jYKT31hg7VqjDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185585;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=18kiEZLDICmo8fz9Hh0JIU/g0khnnnuwmLTjbkH8I+M=;
	b=JA8Ju7jLCx0uilMy3CR2An+U8kPNfkPfeZmD0PRnWdGwFakqGtAVwRn6YSsH0oEIr3f2
	 XFDlnOuodah2Pc1Z55SAsmpODxNbR7dWjc4B1ChFq1u3V26cRL8fKOmQRa7lLM6bHEXOh
	 8956anCP3lvnx4vHQ3jWOzJ2qVahlZ++uSASPQM4kJvAmoz7xpsRjwjxN7mzE89I3j763
	 DTr5uRwh245c3KbTUzGgyWO71X2uRPbufpWqXBvEhTqksvRoPNH/FsXFTcblKABvlWqUm
	 ts5gPkKFSq6AMv0HloZt3HRaxCX5Fg1ZlG4UTxES4Zw56dtyZlHtiG36vIknNn77unA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=feELfiEu;
	arc=none smtp.remote-ip=95.215.58.76
Received: from mta1.migadu.com (out-76.mta1.migadu.com [95.215.58.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D2606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 18:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=feELfiEu
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0A1sFSvQwierL+rCoOpZwY/4+NHivnkc9a4gobhi9Yo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797185581; v=1; x=1797790381;
 b=feELfiEuoa14yGSPQdHmwhx0Y4ww98KxgSyIBLFkSjf6KpI6EB7oqbxM+Y5o+cn34EKD9hvT
 4nhcyGqUfipSgWFo6W4ckx3A5iJpbQtsCQMymz6f/+YZQi1dGZZACuAyv9WtmplyNpKQjeKE4nw
 MOgCfaM+UPO2FUKRtVETBNg4=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6079817b3d67d964;
	Sun, 13 Dec 2026 18:13:01 +0000
X-Mizu-Trace-ID: 6079817b3d67d964
X-Migadu-Flow: FLOW_OUT
From: John Garry <john.garry@linux.dev>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	John Garry <john.garry@linux.dev>
Subject: [PATCH] scsi: sd: Drop signedness checks on freeing disk index
Date: Sun, 13 Dec 2026 18:12:48 +0000
Message-ID: <20261213181248.248301-1-john.garry@linux.dev>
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
sd_mpath_disk.disk_index for a multipath disk. Furthermore, for the
multipath disk case, the per-path scsi_disk.index is assigned to -1 to
indicate that no index has been assigned per scsi_disk.

In the teardown paths, before calling ida_free(scsi_disk.index), the value
is checked for >= 0 (before proceeding). However scsi_disk.index is an u32,
so this check always passes.

Since ida_free() can handle an index of -1U, just drops the checks.

Fixes: 61c0f60eeec8 ("scsi: sd: support multipath disk")
Signed-off-by: John Garry <john.garry@linux.dev>

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index b87014a8de72..e812af87c9c0 100644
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
 
@@ -4698,8 +4697,7 @@ static int sd_probe(struct scsi_device *sdp)
 	return 0;
 
  out_free_index:
-	if (index >= 0)
-		ida_free(&sd_index_ida, index);
+	ida_free(&sd_index_ida, index);
  out_put:
 	put_disk(gd);
  out_free:
-- 
2.43.0

