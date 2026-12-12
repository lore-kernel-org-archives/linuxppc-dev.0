Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94174606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhrG5lfCz3c40;
	Sat, 12 Dec 2026 21:04:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069886;
	cv=none; b=dx94gin3B9XqIxOkLdni5OoPL5Cd78O9fWz/5A7s7C10QbyB3DWW60f/E7pxWK2Z3U7EVUfIFW3Hej8JGGIufFBdE+yiqcNklWFVS45fL6Y+7Z/K+ATcjii9fVvKldMn3V01CqQNhdoD19wjCdAzSEVTO7Yl++5fWr01riC/X0RhnlmTOfkkU4jswosMPX2F6LERZ0UGoasJG9o4zPoWwzti1OJtrvfOhxAkAiSxLt2DCdhb9JoFKJGOdTejmrCIsUhrOtmsNHX/KcYSue9zW4HRfmEG/+jnGRAPQC0IAKY88J+itDbi0nqF57g+uJXPqyMxknG+mWiTiflwS4Ne/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069886; c=relaxed/relaxed;
	bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Wa8N3cON+eDpBrNrEDaCqzM3iKMG3w50JuGf5n8v/ac7obsC16hXjAo/SrYYsq/Mr/dLDjOIJCrhi9PeubVXO8oM4oFDQdudTxV7pNk9408rFUXoJthff/AH9q4xDCf6ZIkA4ouhftWmqyN7U8ojSJB+GOn9+iHIVRjUUVNOg7zxwyArP7qTABEDeOe0ilmADpBim99atfeT+O6d8pi4QfrWWlTHtC9vVj645QXM1fOspYjjQhXY4f6JStjhwTaIO1+Ian1I0n3A9v8dEYk/KEaN3ZX2dXDYQHX55IO7ajbHukU5/uTNMxBWmiU75czM2/4lkFa1Id3c8BF+gmJXLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr3QoodZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrG1DSFz3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:46 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49C4B6181C;
	Sat, 12 Dec 2026 10:04:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C8E1F00936;
	Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069884;
	bh=obgK1XAh0HznjEMtA9kf8ePFl4FtW2qFUcFFY50DneA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vr3QoodZqyrQMZlR1K2JJqCEr4fnR9iBlyxnsjN9nFMYMNej7KtD10w94UkVoGhNY
	 g3Y9e+566QJ5I3rX2UWfMHMkyzKlgZgMI23gBU+QcUbbqkseYPJQmnV8KHPSwfNykV
	 R4sb2/sd25y9AOErySlEGHvvgZ3MBjaG1A6rEl0qzfMxNjDY9h98oxquGNtMk/y5Gh
	 bE3tAnjiIf9gY1UC/4MMIIi5NyBNNmu1C8w3BcN7U4wdsMkV2hisActkFndoWeQtyl
	 W6vG5RtgiKXVWyvrlCbFt7plPTWcY8MnWLW9KQOpzTehhtfrWO3Lyq94XcNkLPlrjV
	 RGIdv8IN0tW6Q==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Christophe Leroy <chleroy@kernel.org>,
	Scott Wood <oss@buserror.net>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Anthony Pighin <anthony.pighin@nokia.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH 0/2] DPAA1 QBMan fixes
Date: Sat, 12 Dec 2026 11:04:10 +0100
Message-ID: <179706983801.3104288.6212347362514087531.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208201803.645869-1-vladimir.oltean@nxp.com>
References: <20261208201803.645869-1-vladimir.oltean@nxp.com>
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
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=826; i=chleroy@kernel.org; h=from:subject:message-id; bh=/LEr93pTYxfS02D8DAueOFO3oeMM3O1x/qjpbwuCz3k=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqh/v/8t0tTIfjnnzJRJCYvnSru+l24vmZhi8uHu1 JPyxb17O0pZGMS4GGTFFFmO/+feNaPrS2r+1F36MHNYmUCGMHBxCsBEbA0Z/koYqag1qp27aPcz 4JEK0++O37eZ9xY+O1u5aG3NAYEt6dEM/73WGpz52uXk9X1yz7/f6w80lz43X1u8jbNB9o7MzpT 95dwA
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 22:18:01 +0200, Vladimir Oltean wrote:
> This is a set of two fixes on the DPAA1 BMan and QMan drivers, that came
> about as a result of this discussion:
> https://lore.kernel.org/linux-arm-kernel/20261203160158.766599-1-anthony.pighin@nokia.com/
> 
> Real world issues have led to investigating these areas, but they are so
> rare that it is not yet known whether the fixes presented here will make
> those issues go away completely or not.
> 
> [...]

Applied, thanks!

[1/2] soc: fsl: qbman: fix race between finding and filling an RCR entry
      commit: 2d7c619ca6c7a7ae779350ada95debf80bf83364
[2/2] soc: fsl: qbman: flush qm_set_memory() on Arm64 as well
      commit: dad67106b0653d804241bf0f90a1a23c7cdf18ed

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

