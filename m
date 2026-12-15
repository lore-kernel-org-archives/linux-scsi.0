Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308047;
	b=SHeJzrG2GyT8Eo6Uj1z7vWHL2Jz07WF4vu3Awfx0EOBiXy9OAS/KC8p7j/gy95iWgtyN
	 T8pJtR92ZPht6QZ13XrgWbB6ovNitFuOIThXdDwau8YK7FvXwV/UZ8DfhIg+NniZXCj+U
	 XH3qQ/Ff59Llr6SvZ7jDdMKdyOAVWaBT+PohVL2DbKRPKoYowA0Q3PTrsddabKYFK7Jeg
	 AEHeHDDHHAi4H0Z7zimitopb2b4y07J7AbDOZgYNoIqsbndPrGaYKpqQkyPGpbz5S21mi
	 ldTcMgw7hEx9AryBBXFNp+KMoO/0C++YqFTLIdjvVbzIboE4LoHjQqnNQ8mjSyRk2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U1OHuC69aBCm/wTBmgXtqfPNy9UFXKOzWmqUri1hnp0=;
	b=DY3p1BVAmEGnQryngofd96SR5TJJAAhwDzk49v3GgoVi29uyj2wkEXAba2g2/dpl5Zr7
	 AHwEXpjVKW0ABis3Kl66w/YQ92QUEaACspWaKty4mz7/nZxzqYzBrmpjjxr4S+rzpYRU3
	 C6T+AT6/OjIs181D55beq/vNJpmMeHj1RIORSwAJUUY3PktBo3eTB9ARrlx23RTngnmVz
	 QECyJF4BoxN35rZmaC4sdcs70JCiD40Ea2U9aLK9mUnQj9me9nS2HLCV8kbOVKdD7zN8w
	 9aY2okWtIyeO2zsUgSIC/OlugBSwA5gQ+mGo4VEjtK19Xiv1B01dkUFEz7J83Lbgejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN4wI1U6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FC3606A327;
	Tue, 15 Dec 2026 04:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN4wI1U6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024F71F01565;
	Tue, 15 Dec 2026 04:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308047;
	bh=U1OHuC69aBCm/wTBmgXtqfPNy9UFXKOzWmqUri1hnp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LN4wI1U6as3a8TTGElC8QIOSI50ATypu4TBMNEGSw5Ivv8583Sbo1FqIdiNDzsj4O
	 yVjjBdR16dZqUUo/fdSkokZGDI9QDMPPGPXWyeBLpHg5V+biKCMX+uNUOuF1GLrJWw
	 thTkpnr4Q3AHqVJEE7fsO6ggN9Sdk7B645rN1Hh6OLAjEW3gzkxucy8aG7yw8qJSz/
	 Iq32pfyS3cMKIgdZ1paOUj1mY4Omd12OEUeedhW4q5JaKUKS1cnBP0gWQInkyz8UHh
	 zvMRGmyQ27Gw2Zj33m7aFBT1phJ/eusC3lAXe/NLtun6P7wyLIJxUN6pcqbfGHBiSG
	 6Yz46VeM/LCMQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: Re: [PATCH v2 scsi-fixes] scsi: target: iscsi: Fix the Discovery session opcode check
Date: Mon, 14 Dec 2026 23:13:48 -0500
Message-ID: <179730176520.1442515.11842232276408383847.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129001752.78860-1-bugs@stellman-greene.com>
References: <20261129001752.78860-1-bugs@stellman-greene.com>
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

On Sat, 28 Nov 2026 19:17:52 -0500, Andrew Stellman wrote:

> RFC 7143 section 4.3 limits a Discovery session to Text and Logout
> requests. The TCP and cxgbit receive loops check this with bit tests,
> which pass any opcode with bit 0x04 set, so a Data-Out PDU (0x05) sent
> in a Discovery session passes the check and reaches the Data-Out
> handler.
> 
> Compare the masked opcode with ISCSI_OP_TEXT and ISCSI_OP_LOGOUT
> instead. This changes existing behaviour: in a Discovery session,
> Data-Out and the other opcodes with bit 0x04 set now take the existing
> illegal-opcode reject path. The check still applies only to Discovery
> sessions.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: target: iscsi: Fix the Discovery session opcode check
      https://git.kernel.org/mkp/scsi/c/16588728c881

-- 
Martin K. Petersen
