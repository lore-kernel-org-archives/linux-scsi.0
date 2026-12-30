Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596841;
	b=A5qaGY34VTBcjj4NnygAT7ydbIChyN8qUPwo6gLEO3VYFDsFDJLopebvhfpy6/+v2wJO
	 p/5rsV6Z9ZGO96Lk8OctH+koR9k+0y5YL95FnV15JR87AXNMQBDyuukymna1J+zFkFDW7
	 17n2KM/vER8X6HWIMi5XsH4ABCqrESUNv+HdQdK6BJ6QmvH9UstEUqE6uUW/Zdxv2UFm5
	 7Cfd0ejxw40mktrjE8TJR47ih4Xt0WnMkpgmqR+iKAOWXTBZfY1pLXh64GEa8s+RVB4iE
	 HoAO7F0ZLrJ5LUVYuJNiFv8lyB1103+oz3KmxA7D+GeW7mlmNW67eH9V87P1RnJ9nDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596841;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avp4Ke6SKtVwUrB4hanSpApZ5R9EKGv5Tum1D1k6640=;
	b=mYGo7J7xUw0x1K2H9M/7zH8VQbcYpkOj7ugS/Ggh0o1vLV4sJA4f96Qr+lR7K4sMJjLQ
	 DrPSiVXXdOmDxQAk0xQGAE+89DtZwfI6++vlrZHucYqndS7Q7EKrHPIVAjVgwiF0ig9KL
	 KxBJobJEqKepTgfT5BagYmRKDZ8ruP14B6m5bLEzSjzbZlZ7GfrHLXDkn8VOsUJW8JJlc
	 GaerS9jKrq92iSD0+6MXxQiRkzFs77qnjEvo0aZogmJxVo084Ky/YN/sdMshooTblToWs
	 G0Ard9Yw2hkT1OeqHbVO3tr8kz0jYueren3mOPGL+A54Ozr0xtyxz3oRIGLP2RBmVzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zxv7dnZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCC4606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zxv7dnZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070D11F000DA;
	Wed, 30 Dec 2026 02:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596841;
	bh=avp4Ke6SKtVwUrB4hanSpApZ5R9EKGv5Tum1D1k6640=;
	h=From:To:Subject:Date;
	b=Zxv7dnZGu30Jh4ATX5zzGetq7PiP9XwoLMe2DYHbuGzT1ruvT3mpT2f3XDI0BfOM+
	 CTosi9nhmyXvNPlU+BuAqFtbybXJoaUct+Yi/8lR/+bMmI4X7DYvLhPopRJcXUIrvd
	 C5Fot31WpeOuV1iXPNtX79nBbOzyj1XhzZZqakhXCdCA63/QpIZogLubLokH7ksbxN
	 KeD2DA97AN/49th+ca6Gca6OEennR8uohttjd7BAwQebxGLspxh2yL9issjC3et2sM
	 45jgJmTBd4sJGWNgQzAzmCcf5jDCUiPZPSLwM08dJjNiXv7Xio4dDEddwLSTRUbIg0
	 Ks5LR/7I7B8gw==
From: Damien Le Moal <dlemoal@kernel.org>
To: "Martin K . Petersen" <martin.petersen@oracle.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 0/5] Revalidate and depop support fixes
Date: Wed, 30 Dec 2026 11:13:54 +0900
Message-ID: <20261230021359.617093-1-dlemoal@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Martin,

This series improves depop support, as well as fixing a couple of issues
found while auditing the code for introducing patch 3.

These are not really dangerous bugs, but rather improve the solidity
of disk revalidation against runtime user changes, through sysfs or
passthrough commands+rescan.

Changes from v2:
 - Patch 1: include protection for cache_type_store.
 - Patch 3: add missing mutex_destroy() calls.
 - Patch 4: clear early_zone_info in case of error in
   sd_zbc_revalidate_zones().

Changes from v1:
 - Added patch 1 and 2 to fix races between a scsi disk revalidation and
   sysfs changes.
 - Added patch 3 to address Sashiko comment on patch 4.

Damien Le Moal (5):
  scsi: sd: fix cache_type_store() race with sd_read_cache_type()
  scsi: sd: fix race between max_write_same_blocks_store() and
    sd_revalidate_disk()
  scsi: sd: serialize sd_revalidate_disk()
  scsi: sd_zbc: always revalidate zones if depop support changes
  scsi: sd_zbc: ignore depop feature if modify zones is not supported

 drivers/scsi/sd.c     |  42 ++++++++-------
 drivers/scsi/sd.h     |  13 +++--
 drivers/scsi/sd_zbc.c | 116 +++++++++++++++++++++++++++++-------------
 3 files changed, 116 insertions(+), 55 deletions(-)

-- 
2.98.0

