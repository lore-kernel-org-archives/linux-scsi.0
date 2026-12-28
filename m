Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426625;
	b=T7iGyi8wNmKqxPHaZBn+/L2vNSZmatOU796a9a9xucPP4KCWTlxmsAeoNBQewwTX4eaU
	 t/vLxmUThsTikotpVAlulz+Q0y6dcToKfJrA+Jejp0s3YxxMe8fSRdMsMS/ckkVb5dXj5
	 BSRYckKRqqOwRPjHFKUOeTC8uE18fcc7qMX1DxHmWhGy7A+lN83qYriDxvNrlUKjJi2Nu
	 Uy7U8aH6kczBYHBd7peHBozW9GzAdJPfUUTA6H5pv74dFmceuSj1raJOlVTR5D5PoNUYT
	 23v9IfdRW3yyPFasFWIOcGbzoqoAXqeG8ZOiXH+yBQiMyMc1NCBuelSrXCCLrfPEsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JBjqcPyILiv/Iap7OVewFdLwUnERKcKM+IpIIB1dKrw=;
	b=zP05/+8lUK73+ZL+tht4SKs0D5GQtysqTTwrC9KAjXiqLu7GfxdkcYTC3T4ldTOGDdkg
	 hq0UntoSNM4ofRna+JW62pgWy9Ffi9M/pmmfYiAdmNipEVTMyRWAseaVdopgqbBNszs6l
	 9RWFA8bjIsiGw7YQfH4mME4Be/xcx4Nn5ie7nSbpaxKhQ2zGuwD1GQez2u4nBdZY1OcbJ
	 2RQzFT5cAt8ty6FiPWXp0MFgTu6KulI4sW8gjGArB3nHIIZ1Ax5KI5ycHW6UBFCm4asZ8
	 rMORG9dqnHTmOpcSBH6DSYDfciSkM48Ftnxqkq5k9y1rrxOESBn4tOBFj6Z6Tk/BYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLx0OSU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8098C606A682;
	Mon, 28 Dec 2026 02:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLx0OSU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A061F000DE;
	Mon, 28 Dec 2026 02:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426625;
	bh=JBjqcPyILiv/Iap7OVewFdLwUnERKcKM+IpIIB1dKrw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MLx0OSU9IiypKUvNmKeFAtspCjUBgTKjuTVM8Yvfh0vD4BkNPDYDu067vsAIzuPnY
	 fwkBuqH6kOwJIOLX4m+Yj9eMQDRF+8hsF3St0pDPdMY4P4vlQ8QCXLEJ0sgRrySM/+
	 DCzMe4ih60UQoXrlQ4N4drY9TPp5HK2y9lS4ldo4FJi62jkyCUGPaEEz9s0CawnJv8
	 7UKceYmH0xaoNkOhCs6dGWz3Rj7DJnMzSWT9JUCi1blmzUI2ZecamNd7WUuHzZT7hL
	 /2NeZqsSjPEhRh/MqeJVeJnqGB8rmAd9FR2RM8V+dPLkm63+ZtyQx4KPW7Vv9XXHDq
	 maT8pQXG47N8g==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Nilesh Javali <njavali@marvell.com>,
	GR-QLogic-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2 0/2] scsi: qla2xxx: Fix format-string and stack overflow bugs in qla2xxx_print_sfp_info()
Date: Sun, 27 Dec 2026 21:56:41 -0500
Message-ID: <179788642767.1776527.7054379962976189742.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211053731.819146-1-irogers@google.com>
References: <20261211053731.819146-1-irogers@google.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 21:37:29 -0800, Ian Rogers wrote:

> v1 fixed the -Wformat-security bug where qla2xxx_print_sfp_info() passed
> SFF-8472 transceiver EEPROM strings directly as snprintf() format strings.
> Sashiko AI review on v1 [1] flagged a pre-existing stack buffer overflow
> immediately below in the same function's PRINT_FIELD() media block
> (leading to changes-requested in linux-scsi patchwork).
> 
> v2 expands this into a 2-patch series addressing both issues in
> qla2xxx_print_sfp_info():
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/2] scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
      https://git.kernel.org/mkp/scsi/c/f647264289c4
[2/2] scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()
      https://git.kernel.org/mkp/scsi/c/c247a08679f0

-- 
Martin K. Petersen
