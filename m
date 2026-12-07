Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610088;
	b=jSdeHOW7ZNulkgLiRJ+cCO+Z9LZEotTuKhDMbzfgrTe16zwkC6LCEbyLhocaws/5Trdo
	 xzgY3NyNuajyImsYuWXioyIOvSkrpezhcC5Hz9UIyiIiLPl5f8NXnPSXSxRRpRx8vhB9h
	 JbhtBHSnMMG6XBpyssh8drr9UdkjiqNXyXHKyeCJGDpG8hLDgnbM+HoydX6TXiZwqPya1
	 M5HvOzdtHz4ab9Z5ZXNletLgMgA+gFpazomW70xv1pZg8I88hIO/gVmSL7/jqsuTbKins
	 fyxu/OhijFroJtk0KWkkVIDh5vJCsHcF/mFiKqN6MsaEXkNqT+mn6X8xDchv5na/woA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
	b=2Cd4Ps4vEoasD/oZ5usuO+eue5ka3zoTDq3Xr9RutX0zgwhvGL4mwo9xZC+E6EkxDQIk
	 DWlAH0Aug4lFEWDoVBOtY77gjw1NyGMq3KGynWCjIvPiux99ymEZ2hhQPG5+6hAEFz7dB
	 Q+awdtleTRB5S7xXItJ2w3VbfVeKCRQxY780xEacoOz887KqHq19ZQwpOlF8mue26T8jB
	 xkAwwtatHAtsi1mEKTIDVbuQYzhKKq0gzWFJD4d8n4Nr0Sacw0m2/BnTOlQUQMjoDPxeC
	 ynDlpYZFr6BswmWbCURzizg779DpbYDeh23UdI+IASjvYbEF7wcYVb9TRrFhRfkYUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NpqjcP1X;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3643C606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3643C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NpqjcP1X
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so1555937b3.0
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610087; x=1797214887; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
        b=NpqjcP1XaeltZWaqd3Fnjxh+ysi/yR2548tA3fhMRF6mH10/eotQixTaDWclucMyZU
         AAKF6wl/JL2wgxriyUZburoVfMbU8CCRnSdkbqOF6p9yeIbfTeC2sAq4RnWxpILRDQzu
         8WB9KlTRM9ZFpLZ2heM4s3In4hbN2EnN2KMds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610087; x=1797214887;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DnBbpN3wCqzh7l/vZQeP/bHv9hWRyfbULltuzwoVKBk=;
        b=U82lTDkOQKvGUN4XmwU3ZelMnbhKTpi1r/z7kdZrkDnJcTPFmwvkbJWeNTZKlju23n
         N7oGfSEtYBMTMuoPEARBjnqjcPpay4VmgQIs+Jz3T5Nz7fMkgQmh82ZvJsPkHSDoMEGS
         niFy35FBPA0SRsvain0n26TS52kmMifrzn6ZZtEj4JQ8hYNV9/+jgCcR8L6y4Sn1mFI4
         LB7+ChV5PZRcP9pywMJe4wtZgouCsAdP3vtAmW+nW8gkor2Sz9aymJ3/v4CRrlzNixjM
         VkZaIxfF6uewUdqnZoeCmfUncEKwByk63sAj/QY9ExDGV2iLkqeMcywtp0m2/RNYH3Js
         5jsA==
X-Forwarded-Encrypted: i=1; AL+hErEJq/PPIQmdkaGkiHVn1AwxmU09QBaj9EaHZWZtnfDSuLn6vti8xerRNlTR1G7RsB+RsLDX2AU3imY5@vger.kernel.org
X-Gm-Message-State: AB4q+uGEM+Q/InBJLcY5r6W+Nbi3DuOlA/YYceVnQUe89K+qKLHzg3hh
	mQu3fKvn4uJ3bCEpfuYBIRt1SpOEQ+cOxu4Hs6sxBi8eUJ1dq3PzNCCU/ExGNk43P8M=
X-Gm-Gg: AZFdTZfWHMiy2g/WKRIQBYdrbujExQ+VyCvVboFTVoIl2300jvvGHRAGWxeHQrVmWtM
	hFB8nK8Ta05UysuiY8z1qslY0VsGWYoPCc+JTfel/rvHEGB2mMnon1HPrDORWl2UIelu/iRaGiE
	s+wTC0iUTgva1OAEkYvXBO6dFHGOt8KfAeHre9Shbmd8cCaAIvjujMLOsDF69Xg8N1HWJIMwwhd
	Tu1dOEWV/Tb2MIC1cf0YnXa/TL6lFBQKwDEx03RrvrYaF9cJJLlxb+E8AqWWjuFQHXyaWUcEmGY
	02QknQI/sb3suMm9dz0DL/VDYwamw6zO5qvMx6GK4k6gxXl+R4T5Y92BSGHxqSp6x+uXyfN3g6d
	o3+2nCA69bg9fHe7SLzHoIbR8PG88CVJqsPsfLQhP60e8NeXhCiJq3NacpWnwL34ZnO0UY/W7zK
	f6rEc31hCR4Y3gCy+NXkIcVDLLPnIg+ZCt0kvoAW1ZVULRyd/maY/MXN7Cm+LtdpTJjSRhmvSOU
	VuTbK+wPlReoydaRiTUY+XctCiEI8uMttv+GYvA4huiCMdIqfl8pXa5V6t/IJ3D1+qelU0CWVVo
	Lv27mNqF3YMjHohwa1PgZJkMl6iGIF6tsjYfYIOe+blKJO8MXrqlUDkKgr/sdjHnMTcQmaLvXgG
	flDpPKflKwEwbi/k6JUbgOU7YIwmPl1enAXWoYsAFyNBSKQTTt6YJxEk/QzpUkILXkKIJfMr/Pm
	9fuwoj5jEUdPz2ckhoy6Eop4udXdlmcDECNnh5Qs3rgRVrWrZN6lJUxIfbmtkpeQIPjiErSTaIH
	5oIWG3SxlzklHNceRIrCLg=
X-Received: by 2002:a05:690c:b9c:b0:8b3:5314:54ff with SMTP id 00721157ae682-8b660d480camr34975087b3.62.1796610087177;
        Sun, 06 Dec 2026 18:21:27 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d769a3sm41191587b3.24.2026.12.06.18.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:25 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:22 -0800
Message-ID: <cover.1796609223.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 0/4] scsi: sd: Fix WRITE SAME(10) data corruption
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

With scsi_debug and 512-byte logical blocks, a 1 MiB discard at 2 TiB
succeeds, but it's the first MiB of the disk that gets discarded. This
happens because the starting LBA wraps to zero, because it doesn't fit
in WRITE SAME(10).

Write zeroes can also run out of bits for the block count. With 512-byte
blocks and a 0x20000-block WRITE SAME limit, a 64 MiB hole punch sends a
count of zero and leaves the whole range as it was. scsi_debug doesn't
unmap anything when the count is zero, but in SBC it is intended to imply
that every block from the LBA to the end of the disk should be unmapped
unless the device sets WSNZ.

Let's only use the WRITE SAME(10) modes when a 32-bit LBA can address
the whole disk, and keep the queue limits and the modes in step so that
requests fit in the count. A request that still doesn't fit is failed
instead of being truncated.

v4:

- Fold the discard patch into the write zeroes one, and retitle it
  (Christoph)
- Shorten the commit messages (Christoph)
- Move the limits lock change in max_write_same_blocks_store() to
  patch 2, which adds the check that needs it
- Move the comment in sd_can_use_ws10() next to the gendisk capacity
  check, and drop the comments about the limits lock in the two stores
  (Christoph)

v3:

- Update the unmap write zeroes limit in zeroing_mode_store(), and
  check and change the mode there under the limits lock with the queue
  frozen (Bart)
- Change max_write_same_blocks with the queue frozen as well (Bart)
- Set a grown capacity under the limits lock, so that a revalidate
  running at the same time can't leave the disk bigger than its modes
  can address (Sashiko, Bart)
- Fail requests that don't fit in WRITE SAME(10) in
  sd_setup_write_same10_cmnd(), for the ones that the modes and the
  limits can't stop (Bart)
- Drop the patch that disabled discard when the granularity is above
  the discard limit. That belongs in the block layer, and the new check
  stops the truncation in the meantime (Bart)
- Check the gendisk capacity as well in sd_can_use_ws10(), since
  sdkp->capacity is zero while a removable disk has no medium (Bart)
- Use U32_MAX in sd_can_use_ws10(), and fix the comment about the
  capacity in provisioning_mode_store() (Bart)

v2:

- Don't select or accept the WRITE SAME(10) modes when a 32-bit LBA
  can't address the whole disk, instead of checking each request
  (Christoph)
- Clear max_hw_wzeroes_unmap_sectors when the zeroing mode doesn't
  unmap, since the zeroing mode can now change on a resize
- Change the modes with the queue frozen, so that queued requests are
  not sent in a mode they were not sized for
- Disable discard when the granularity is above the discard limit,
  since the block layer doesn't split discards in that case

v3: https://lore.kernel.org/r/cover.1795967558.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1795842371.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794069087.git.chris@chrisdown.name

Chris Down (4):
  scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors after a mode change
  scsi: sd: Don't use WRITE SAME(10) on devices requiring 64-bit
    addressing
  scsi: sd: Fix WRITE SAME(10) count truncation and defer capacity
    growth
  scsi: sd: Fix truncation of WRITE SAME(10) requests that don't fit

 drivers/scsi/sd.c | 126 +++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 108 insertions(+), 18 deletions(-)


base-commit: efd68f17acca65f581b9f2fa9ba50c8643ab544d
-- 
2.56.1

