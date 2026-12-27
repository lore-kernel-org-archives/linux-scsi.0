Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395495;
	b=Dnie8tEbgCafcTHDEoI3Vab4Fa2kWzHIINOPaHXSG21ES2RRWJ0ANbYEAaMhc8zgGFg5
	 AnxaLkl2tfXvgvBiUwkCrSFXnZSJKsLfSyLJqX8e8ARGq1iBLxY0GAdH36KKO02Gk7g49
	 Riem6GI7/QZ9Dmo0hOAzUB2YTMJCpmoZcOmhJfuic1NaxydMK/urUwWv/Wa+/N6qZYpcO
	 j+6VcASKqKoHF+cRZycDJ++5LL1343X1qKoLrC9oWiCLya4AXvt5+kihFaDkijVGbxvXc
	 lHzG29JP7XhLBsrXbLsojBhGaqeSUSJfRdWvnVcpK6+9m+jvMLHf7Ziz7/egzjcI4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7SNn6iKpwCwQtLzK3r8LWN+mNkfvrgPtB+8l3TEIuB4=;
	b=vkAnV7zADa4kSXQPGm2cUY5dTNtrex31hS25Np+y5dcA3KJ5lw3xf/UsadwTVQmpGkVK
	 Z5zDyG+uMl32ILvhzXAAQB1ZdSfY+IMG/axZFfbRLgJ5ibKSB24L5dgROoRru2GvpuJJm
	 DUTY4/gM/wonAPODF1zBN+UYJPKZEsvPjv7ZcjbotAVFD2OMcFIhbouiRxc3VZiOBBI8g
	 3zl3tfqnfYjbI+36bsRUbMhZtfy9ycaRF7RgNJPlCEErWeVCkmyK3tzE9LlCSwnS6Orv8
	 40pM/YdegPoiYxbDnD4waJx4YyQS2nWk3qOYJ2H7UdnuYITiVybwWoN+QzzZwKZ2NGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrthb34b;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB8F1606A31F
	for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 18:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB8F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zrthb34b
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-86628f432easo2161278a34.0
        for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 10:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395493; x=1799000293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SNn6iKpwCwQtLzK3r8LWN+mNkfvrgPtB+8l3TEIuB4=;
        b=Zrthb34bqyMroo3iV2r6Im0hqZbImRK5H1eT3NmFCKl+9W1gAgPrXqDZSklFZPvuV2
         1QbXTEx/f2w1TzqzmSC1Ydk09nbYvAcyd3ogEgCPZWpwZUudOyEl/sF4/NxoFr1b9dLX
         8NLPFKBeGDrq2XD6ZUzeEEVd5CDfN444T9gb8qqUAU6daqKuIRa7hqq1xqdM74Sc69xU
         DHreRhr+3aSJwNB/GYx/7jHD8vhKbudDV0GiBKIciNdTqTojoxRbZmyMOjgBjyqLMTzX
         JLZD7n05dAoRRnNCOmIeEU+iLJNW3xZ9N/crbfvuknvDMzqCTVa29dJhc6U4z/fNLdc7
         p8Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395493; x=1799000293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SNn6iKpwCwQtLzK3r8LWN+mNkfvrgPtB+8l3TEIuB4=;
        b=J9Jbr7+Y3ox7VzSR7KfXA5kpXNOZfm1DOS2mUIy7u6kJnkWjJCT7Z/KXhspWsSrEWU
         +pUeYVnelFVLK1IsBdWgWqJGiUe10TIHYlJaFIzvAydAABKA2lahromugk7cP5E/IE/c
         Ipzdd6viYoMRCB33+QYHJtOhGgbhImBEUbYVE8w/4dAXzCsSs0K/pg2tolb9aC106wzU
         im9sBg24XpEz8O9sJscdybcXdqNn8hLNQH8YtYm0XpvSjxznnSOBxoJ72a91bUH9Clox
         Gqm2LiphWRW0d+Z7HeDDr2pFPoUMxthe7ogh3r8cLleMrT43ViBfnCeHPB7KAzE73NQe
         P+eQ==
X-Forwarded-Encrypted: i=1; AL+hErGsKyzM+QpgS3K9Kp4WTrsYWk41YiLd9E2akNVzPdWxa7sjlZHObDc+AqIdeZJcQQoCOpy4Vo9bopww@vger.kernel.org
X-Gm-Message-State: AB4q+uHx6bCzP7D0zFdKrtXy3YqTtgGpzWJY7wozM2xBETNGXbYnGUvw
	RGPyZzgeT/nPXL6FMrfdvY1Z01hlaTrPdL8beByiYL6Pn4CarhHaUZfi2IRuzWRPLpYWfQ==
X-Gm-Gg: AZFdTZfWlUHdDbqaw5huS3W3vUm6zt9xKf1xlldKOPTerZF/QgCky/Fv8Hr9yaDhRRQ
	9C6n1SwPXhK0ep7C3/f0KZXamJZWDi1E6Gd4Koodo5dL287P7czcVM7fqUyXLymkNKZxsT+KnvX
	HN9u1Ik5+yoDVZ4p0AKW23M2/VFtAGovZ+g26j4RrpmQQ2znk4YOGy0K0ZoIozqkYb4VpRXahlH
	X0GcckCPHs78oSS9Td6Wrd26LjrFk3Z9GfJ9KM29mYgp6zH455T/3bIkrMzSd3Quq5EVphzrmsp
	IpqXCpZf/GmToxVB3L/v/iUpTYq+vFWzmECx4OehVI0jdE1jIn5UN8Rxw6E/A6SP8GQ1xycGyAa
	1O22IuSRp0GMJ0dP21B2Y3yvcgiOn40xm/hGISw4qxl+ig3vf9G6qbZXp2kJMCkELFCB4khzYoA
	lsFQHKTwG0Qf4WnkHa/Hb8ihiVqE5MzgQScQBCsmagD45xukOH7dipgbRAnwNL6aEEqusnn2BZ4
	OgEKMfCzSNtrmAzEs0Ob0nONgsAkOe0kvQcV6BjNmIB6JG00+1oT+JDjxgQ3rWtvn8mmY/WPWdw
	LfA2B/YrjJE0K2GtBl6GhMU9TBkIQZ8zSftQ8HgPXV53jeM+S4lNYD7+lCtWhUUdtSoi8IkoMTt
	4d9u/JDxNoVpYwujJD1CIYTKZJqaN
X-Received: by 2002:a05:6830:264b:b0:866:7a1a:fd72 with SMTP id 46e09a7af769-86684003509mr16087506a34.11.1798395493455;
        Sun, 27 Dec 2026 10:18:13 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm24624133a34.23.2026.12.27.10.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:18:12 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH v2] scsi: leapraid: return -ENOMEM when the PHY array allocation fails
Date: Sun, 27 Dec 2026 12:18:03 -0600
Message-ID: <20261227181803.125725-1-hmjm081106@gmail.com>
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

leapraid_internal_exp_add() returns -EPERM when allocating the
expander PHY array fails. Return -ENOMEM instead, which is the error
for a failed allocation.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
v2: add the Fixes: tag (Sashiko)

 drivers/scsi/leapraid/leapraid_func.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..fa82320b2fed 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -3766,7 +3766,7 @@ static int leapraid_internal_exp_add(struct leapraid_adapter *adapter,
 		dev_err(&adapter->pdev->dev,
 			"%s: Failed to alloc expander phy array, count=%u\n",
 			__func__, topo_node_exp->phys_num);
-		rc = -EPERM;
+		rc = -ENOMEM;
 		goto out_fail;
 	}
 
-- 
2.56.1

