Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218723;
	b=skGD0MVShEPCWTEnVWDSOG2tw3vwbSL2Xjsu5I6lWuPoJ7s5utgKLzPc/Q3XvC+6XD99
	 Mtk2yTGkFUItshbbz9/m7BHHp0lAlovoY+xnVHi5eWMxT3JIhKHL0gdJr4zuM6jytMhvQ
	 I/3BpMu4Ks0atOJJ9086vUV9O6+07XOp7nwakOTuwMQFVkqvKQSh13wVkxGf2DkOL7+hF
	 Rs7TNwrBOz1nvJqGUp3cwNYlth1wR3CcsvujxZKL4Eashm5E4YvbRHGT9Tv/PA5Aqi+Ha
	 +tQhyLaNEoYT6QNVVbpThQYyVTsnGiMMiXYAQRoEvRmvtsqpsqjFSKDKxKaMEiefAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
	b=3ATFJ4XWeyCiWjHB7PweDTFsCYRiKufyJ6y0bqzODEJAK2nOD2r1UuQyFw5fK8Q5JcRN
	 w+dUfgfboLKAVLSWduVevVylRY9up/q9TKhL9DJbwgEV0YFrBlYH+5A3eWgxytd9FMzbY
	 cb/8k92bIjDBk4Jn6EA1QYy7jRT9v87Uz478gXOVZ0zWc7QMdz9i7Yt63NGoPM3eLH8fd
	 OuJD1zb3f6f522wh8PlPcJtIROxmGOk183/jxMTZUM6xRv1HCgp8Mcfr36vxKnx0JHkP2
	 wV4PH/sEhqPQjZezNhYKBf2XdUDV6I2uGPG2IZDzRVbUURlGwYGxK3hej49ispIncuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjleFqOY;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31459606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 17:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31459606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjleFqOY
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso1173249eaf.1
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 09:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218722; x=1798823522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
        b=IjleFqOYI8WcQP1791hUtWdb6KeJsIeC0jd3Ijlaxv5CvCeKW0D+scLnT6/ZjKB6EL
         TT4QXzHfHbZQVrAmcXXf+35zQ8ras4JwzTlYthRUhF5335mS4vBZVcwQ3LeO5ox7GRtO
         nrQXSszlypC02wg/EHvvV4O8G5rlSu5EbDINaPrh6nAnsCpls/ckjXQCO8KUsN33QaUq
         YQWQ45v5uKnjdU5QGo+liK2T+d1FFFqxVKyZ9dP1ll8+XyNTUUeHn51WBOObSSEpPJQv
         2jntJorklF1aoGsNmEEQ6LaiEgjSEmXDAmIZMbqCrOb2P6U7nKlcYeTyGqozHy+sRev7
         8pVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218722; x=1798823522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3GNA4i/rbgnDA99ChS1zn6z9JEahxa2U4oj7Dw25ZY=;
        b=B02ZdsfbKciDyNdKZ/Ts6lHv5FHKcUF9jsiN3u93OM9Ip5ZDekeyNMd+wQqbPJQhV2
         JqL/UecdG88FkMyU/OdsJsDiAoLEiPJ4hyqqH0d8YJ14QrQeNVr0dAeYOiWNKggDuI5K
         SFQ8nCjmao1r54yHjd/OH60SRlZB8zPlD9zWGkK87SAlztXloIx5pKOnIMvNjQF7G+GR
         abtolyXJ49OZAtctVR+AkDUiD1UCDc9iIF7LiC1k5AQWJPKdB9XzGTKafqkOrZVvfcPw
         n2mLkOCA4hWeHPzYuB8KWCLqGlvJ7WpPalsFuXvhQ8ZqoGwsGikegHp+3Q50a8SMwQ0e
         /1/Q==
X-Forwarded-Encrypted: i=1; AL+hErHrYuYfsqLTZe60kEsVB+GnhaanmYDLuAbfjIaJpz2uWtbk3isuAbX0ga6R9JscvOUarDEWirv3VDug@vger.kernel.org
X-Gm-Message-State: AB4q+uFbshSVIWdvP/dPznlCiqY3qGEhbA1o5Ai4An8jBQV9rTIfxZgO
	tPPuL4dOAlNteaHLq2N/ZUgqoRG4/6pbfMdAnU/1F7OaxR/nnwz/16FK
X-Gm-Gg: AZFdTZdJshWSxKzWudczqsnDYzaCagY0WUzeMg211WMnPEreQSpc3pdUkc15F9GzOWW
	7f2mgyTrWC6ck0jxj0Ha/xLH766VopAFa0fpAVtNUaafRU37d/JuijV9PQsZPbSSvk+UPkkwMy7
	dh1J11tky0vXECcoBhFXILMg3zA/T/ROmQBlyNdJCVui0ab1scaPMQ8qyP+vsVcyPg9cvgnchQR
	Qe8N9iI3BuuWHhQ9DlW7hAYRwtjF3+mhRnOi9KrMZwO0Dn1fXnvqsmZyEFyiBoDfr3QbPx/kL0Z
	h4BE3IokrtJRBX2LkOky2y9YEmlkHCpYanwlsqoPK8CBSGNO8meF5MXes5sZjjabavlONEkRWMA
	fcORvsuoL4zFBtbOOCZhLAJ2/IYsDXQP1RcmMjf3rNeDJEmcnt5DF8y1bLsWbKx4CrcFkQWkIHO
	YMIul/drS9GykUMAL2DlnNHv1P8NacYFZgpxtdoeRwKOIAF8ts/mqXXbAkghhavvPZpy20Fnpji
	esq3JY5rrPH5cdnGifkQ2af0xVxeBm1mY7SA/A6/pqyH+9Vr66PHySJiVt0Aa3+ROvDYhyKTOL8
	Agcej1H7ev5g3dwLEmd2d+9ig2NgP5l1Eq0xWqlMOS96CCGHb4Do+83nY3rA02EAOs8r8W3xmZZ
	QCjih/PA=
X-Received: by 2002:a05:6820:1891:b0:72f:a9e0:bbd0 with SMTP id 006d021491bc7-73ac695fcc5mr9862612eaf.48.1798218721988;
        Fri, 25 Dec 2026 09:12:01 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm13816997fac.12.2026.12.25.09.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:12:01 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: disable the device if requesting regions fails
Date: Fri, 25 Dec 2026 11:10:36 -0600
Message-ID: <20261225171036.1132541-1-hmjm081106@gmail.com>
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

If requesting the device's memory regions fails, disable the
PCI device before returning to avoid leaving it enabled.

This also prevents cleanup from releasing regions that were
never successfully requested.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..b2c70d6c0b45 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -6946,6 +6946,7 @@ static int leapraid_enable_pcie(struct leapraid_adapter *adapter)
 	if (rc) {
 		dev_err(&adapter->pdev->dev,
 			"Failed to obtain PCI resources\n");
+		pci_disable_device(adapter->pdev);
 		return rc;
 	}
 
-- 
2.56.1

