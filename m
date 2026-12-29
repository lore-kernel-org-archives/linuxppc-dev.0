Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F07606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 21:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzRNX41n7z2yQG;
	Wed, 30 Dec 2026 08:36:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=165.173.182.15 arc.chain=zohomail.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798579082;
	cv=pass; b=mP4nA84f8UbscM7PKxhZcq3bCLbNUplFDMaUQT1irq1Q8bHNjGqAPQ+TPeFSMFsbO2+oe9/u8xSnG2MdRyXeMuIBUKZLTTw+P940kSIL6krEyO7zBNo9otIdqAii03Ng2qqJO60bpi2VhRB1evGUDXPtoWDsWT43YoO+xqBUjzuFs4+MjITzhuttaCDsUxw8Q/J9H+P8TROp0+70dRz328p/pjWjOZvy6zhKFVZYCp+t3TwQjzVWJ+gwWD/JlHS5RwJmEYPYQxGV77iGzNh4vtKO/FLFSRvfngDeZPd3s6qQ+TOWXRaBWgpkFWzOhVGuBwD1vdyvEszMlV+npgN0Gg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798579082; c=relaxed/relaxed;
	bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=kg8aXQWuzj0JyD+7hYqspLgzp0C6bGrD5p/eY4ut69mcJlSmF3BqmGiyqJgv5FykoKXnU7AQjgxUNXoQ7SzyMPx7L5BvGg1U34qkKWrjr91TUy5CktDjnjqLfc0CQbCG3u/imgijHPxJkhz65crqFjZKUlU1c7f+f7cWadHowreQyGq2tvcbqc/OoKJV+MU2/IHYllB+SloEta2HBXLTMX385DPnoV3wL/3SKQ397/STNIj2AMBPuQI4jREeCt9Mojsct3BJYAFyiDAu0Mgk6SWo5jRNfVUMRMPQZCeqev8sRh0zCpOWhUZsKnIsBGHuyfftAthkTfV50XB4/nQ5OQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com; dkim=pass (1024-bit key; unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E; dkim-atps=neutral; spf=pass (client-ip=165.173.182.15; helo=sender5-op-o15.zoho.com; envelope-from=laveeshb@laveeshbansal.com; receiver=lists.ozlabs.org) smtp.mailfrom=laveeshbansal.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=N4Zvjh9E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=laveeshbansal.com (client-ip=165.173.182.15; helo=sender5-op-o15.zoho.com; envelope-from=laveeshb@laveeshbansal.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 1804 seconds by postgrey-1.37 at boromir; Wed, 30 Dec 2026 08:18:00 AEDT
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzQzD3Dfwz2xyB
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 30 Dec 2026 08:18:00 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; t=1798576356; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ZFB0PqaXWV0yRR96uK56BgQm6+QoNkcbKnW0Y8wMUcbiqaVj3AuOxftGvEA8UqPI56VVVDZyUR2OfF+MeMR4xPvkKtiXb0FvPouyDRR05a8A0z+2WuPjuZG9mb5alWsaf5482j2QGoSLdhmJDFmxBuTFDoXuhkD/myzsLzT5xec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798576356; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; 
	b=RTWGAKFajKAfLuew7uBQKY1RTfQIiagJXZ//kaK5PDBHnZAo8oi2KpOh/Je5sp3CMlGD6f8Zh+m4LmhDdC4+pSxwaFV6OdxtILa6T3EnrWfgQRDXYdCVPFsguAU5lGhuZ+bRB11Pj0HG1ucLyCOTUAgki4+iPnEOzLw83l2j01w=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=N4Zvjh9EIMx92pLT+VizIzppzjNm2x3SrFGmvYMHkaAreeNHV2h8mrB751udp4u7FJOomcGxnV7fVGPdgKzIjE+V+/MXm3wDSppd1CmQ2kiydc40g/586cnBl5ur3vrbCtGgWQWubHwwqxpetZyIEP7tL2r/aY1EC4OPEi2GcgU=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=bNT9WRV1wnDs2ZIAxOF3xyj5EgNgl8hyRDKCUkiNZkk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798576355152426.20396546823406;
	Tue, 29 Dec 2026 12:32:35 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into lib/crypto/
Date: Tue, 29 Dec 2026 12:32:30 -0800
Message-ID: <20261229203230.21820-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested the common changes and the arm64 CE paths in a KVM guest. AES
and GHASH KUnit passed with KASAN and lockdep. dm-crypt wrote the same
ciphertext as before with XTS and ESSIV.

On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
512 byte sectors were 6% to 7% slower.

I also unlocked a LUKS root from an Ubuntu 24.04 initramfs with the
removed modules listed in it.

I checked sashiko's Kconfig point on patch 15 and it holds. I ran
olddefconfig on a minimal config with DM_CRYPT and
CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
no such problem with a config based on the arm64 defconfig.

Tested-by: Laveesh Bansal <laveeshb@laveeshbansal.com> # arm64 CE, patches 1, 4-7, 9-10, 12-18, 40

Thanks
Laveesh

