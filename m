Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D40606A31A
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 10:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpOH+OOM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jm5Rq6Df7z2yVF;
	Fri, 11 Dec 2026 21:29:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796984999;
	cv=none; b=hOYiNLyhzSliBLgfbKhIoHdZCYzOYLdTk8DI8ZKKhbEdodU12iIPbedKVcgsn8ec+Gf5fK8eyCbiXVeLljr4NQjxWixmmh9vvUYL3pUvG6/KKQM+YcqfedxJI9abo+bv2N2oxmpNNugdXDJ0BfXAS0UXvsqiuI9zUNNUY5hT47zmvbHGl74fgvd6EBuJKdb2eyre5w+Dybf7ogCo2sHz327AZ4Xg1qPhV0pat1Wdfma4MEJPbEZKmqRe6e2GAtopUf2nRh6Fk7+3XeeDEo9AjFFRuIcfeErKeoXgV+AgNzR8gdEkTDEP/NhT2SNLU8bgAlWFMjiJ8+Ozws5BP19fBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796984999; c=relaxed/relaxed;
	bh=H1mcH1YLckDW9JZdqxJTJ2IoXvD5I95KNqUXQKzCVSQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=GRXeAxNenLIdPgNG7r75IM0D6voz+8RM/2POiP2ouYnOjYTfuYF4EMo9sI28bst6pkEVPWp/b8x4qSgbAr8NKJX74ZUUE4NwU8PdTuy+7t+alYeA2ywUeRdmVJ4c3A02nMytQdIP7qXUiyY7MnrNQ2VPfeE9V7vOz4Qd9X/FXq12ithcyVY+Z23dflDUPcqzpMVgxNEkxRPsLY3Mto5d/h++USEH//mUsgK7IGsri0KgiKcBreQn1mD2OypZfCulZA7kHohwMV0VVRQK5TtOnn4c+ZvNetKmWT9hPBb9Md51M5f39sK9sNOHEBEvZf+016xAOIcjQUizZ0bRbtMSoQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpOH+OOM; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpOH+OOM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jm5Rq1Mpsz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 21:29:59 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 96D2C6114D;
	Fri, 11 Dec 2026 10:29:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF701F0092B;
	Fri, 11 Dec 2026 10:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984996;
	bh=H1mcH1YLckDW9JZdqxJTJ2IoXvD5I95KNqUXQKzCVSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZpOH+OOM6pw5UKuxh1MnVTwlRh1V3DHTupAfDCN0US9kaWS4XNGS7LaRfhD/R/1V/
	 SdMDbWzVzWHZNSoJ0jjPQoS3SYfMLK+g0+jst9BrNPOwZTr3YrKKp4frqUFnwW5vTI
	 lMUPrMQ9T5WHm8Ulze7xvbe0lBoZhvsHxg10e8DKIrlavHj6REv3N95OXApRNOJedN
	 mrm28Sfli0H7UPv+B7Xleb+gy0h8lQkIwMQRFWrnVUzlDjAf0k4j1x1W+0aMcxTjnD
	 cuyNHhP4Iy03GLB/dzmF+uhxAMv1vr+7rbYLkA93Eix8Jl6HDmoirJOA+0U0Gcpaz1
	 ed1mfbruTnwKw==
Date: Fri, 11 Dec 2026 11:29:51 +0100
From: Thorsten Blum <blum@kernel.org>
To: Thomas Huth <thuth@redhat.com>
Cc: linuxppc-dev@lists.ozlabs.org, Thomas Gleixner <tglx@linutronix.de>,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-spdx@vger.kernel.org, Michael Ellerman <mpe@ellerman.id.au>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: Re: [PATCH] macintosh/via-pmu: Replace GPLv2 boilerplate text with
 SPDX
Message-ID: <axvQnxPncAIP1Omc@kernel.org>
References: <20250915205112.353656-1-thuth@redhat.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20250915205112.353656-1-thuth@redhat.com>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Sep 15, 2025 at 10:51:12PM +0200, Thomas Huth wrote:
> From: Thomas Huth <thuth@redhat.com>
> 
> The FSF does not reside in 51 Franklin Street anymore, so we should
> not ask the people to write to that address in case they need a
> copy of the GPL. To fix it, replace the boilerplate text by a proper
> SPDX tag.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>  drivers/macintosh/via-pmu-event.c | 17 +----------------
>  drivers/macintosh/via-pmu-led.c   | 17 +----------------
>  2 files changed, 2 insertions(+), 32 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

