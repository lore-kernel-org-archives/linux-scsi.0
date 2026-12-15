Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308059;
	b=eEe/wfWPDtO+wcRWUIQonl1JazD3829jUfJ7toe2bG45GKsA3j4aajNSvhx9WobKROis
	 A51TucvoUeXj3WS8erD1hZMO8xaCfN++ooA3xre0C0J0DVMLvA0/6hR7G5Tgil4naaCc3
	 iEIUFSl6GfgLOpZlg0AqZNSAynATXnLzOT8KGB2YoYLX1pfxKQJnfFQzW9epdNxVFnzzr
	 /Se5XJeyDPGpYrnrIPGqpwmbCbKktRrV69Fj6hrGlDeOFWc4PF610/vdiUMeYex60AeyZ
	 pxcgdA+ZK9DW1S85UaQQu32AdZMrY0HxjYaObIi6sEZMrkD2EH35/BSeuXkTbdj9G9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ce42gi/A8HyUZrHAbUUjuY07/Lw6DuWtps+tVYSLt3c=;
	b=rZ3JoFY1Vud9pBeIru01XsFSR3avYsqlkR+gaXKGJa71eUxP8N510IVSp//wMwVc720H
	 dz5EO5BflAqZQZegvXgn/zD4Lw+wPA5kOY7taxHh3qt3cDFha9RgbOd5HJM2W1klKCx6u
	 QQ91uQFcerINI4eVvLuh+6W+U41Wk68GG8riSAcVYEtWXBCA9ucK+48FXGEr3utnZ+131
	 CAc7GRcYAiwmZnXfileWGD/HcripfSL+PAj8otMeWMK0ZjZp7oGTx1kYyyiGGTn0rE3kx
	 pamMHv0IGs5G8dn/rX2XHbsZW3/+R84QjvXPMd5I8/zNMz11pSdkkN4anBvUi4IQapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3foURfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAC7606A68F;
	Tue, 15 Dec 2026 04:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3foURfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B1A1F01565;
	Tue, 15 Dec 2026 04:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308059;
	bh=Ce42gi/A8HyUZrHAbUUjuY07/Lw6DuWtps+tVYSLt3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A3foURfkfAJJwK2lWHxmAvcKD9cgMfSzhnjeiPRCW4yI51triUmZSykh4N5BpyJ+A
	 BD1VZ9tF5/lDXleWScou1y9Po5r2Bs/69N/XijsNIHiO6YkGpUqtmWjph0dm7yxEZj
	 1wHDPjGSFGRM8B/3+MVy+KUoBD7BxSlR1k6iAMLNCNPi01MBhiA5DBmfJ+z+n/4gut
	 6lKCipb67kNs+DmZyZ6bjWpZvJ8zObIBwzy/4wLNHjiO5EgRW8Wl3ct6AFXk8vsf/V
	 dweb2jw1GJqa9uGPGI/c9SQI2n2xFw5TbzBoJ5w9WTHv2Ym19m///FTxbj0yN55Bux
	 v3Z1uDKECRpiA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] scsi: target: alua: Hold tg_pt_gp_lock across the RTPG size check
Date: Mon, 14 Dec 2026 23:13:57 -0500
Message-ID: <179730176506.1442515.4302314029424472060.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev>
References: <20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev>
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

On Wed, 11 Nov 2026 09:27:19 -0500, Qiliang Yuan wrote:

> target_emulate_report_target_port_groups() checks that each target port
> group, with one descriptor per member port, fits in the allocation
> length, and then writes a descriptor for every LUN on the group's list.
> 
> The size check reads tg_pt_gp_members without tg_pt_gp_lock, which is
> only taken for the list walk. A LUN attached to the group in between,
> e.g. by a LUN created through configfs, adds a port the check did not
> account for, and its descriptor can be written past cmd->data_length.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: target: alua: Hold tg_pt_gp_lock across the RTPG size check
      https://git.kernel.org/mkp/scsi/c/7af18ae6b84c

-- 
Martin K. Petersen
