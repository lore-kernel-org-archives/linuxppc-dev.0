Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DAB606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7NGKDdK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhhlJ63z4z2xRm;
	Sun, 06 Dec 2026 08:46:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796507196;
	cv=none; b=SemPtn0fY3q2J7pxoSx40pvl6wWOvfFa5a64Z1N1gJfUJCg12UwYXfPNo1MV2pqQIcE1mbEs1hd/mD6UTeaiDsn2U1/jSij+OQ8UPABukEBDXKvc0G1b707ftdKlektXWVN5pli4ebjY5h+gMkgBu0MDTg50kAc2ttizpuKrg3YdM8JT3p2fGxNjLkofN0O/FJCGNN7WhzUyrdxWjSfHp/m5M5GVGj79nvUWtoZmo7rEOoivEp1vT5PKbR0Fp9412f7WShXkcbqwHle8G6b/XEw8Vv70S9nANHSCMqj0++LhrSFgPoEvwQUU3bpJGcswGatSu+/NMboDJrORFEqoTA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796507196; c=relaxed/relaxed;
	bh=ASVTeKP4H0XWyn+hV/HGxdXuqRGLnqB8Hrz4uKJV8iQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=eYqUfuDZUBmKheEOYhGfXg6yVZvFD5Q17s3qQEhEos1TupgnSLMLpMi7OglPWlJMAzvtQGk0uF2xAPOwzv4NWR12N/AclHxtqs9uwe8/A25JreL+hnM62SDQInT+/0HntfkRMFlDKG6BNdrl/+jRmzlgjzZnGK7XPyeM4S+D6t60GY7Zx/lpq1mdC/SFou3tiSzR/EEeEsQMigDrlO8YQZEZ4Ghx0tVfCBDPQWfGHNNH7jCj5nI+/D1i3kmsuR8ng/jqQ0qmAA089dfOPcbmtvHWArUuo7NCkq+hej9ztvv4d0nXl0G1a9FvcJXY+FYgSPit+89wIrzeVJ6x2VHuEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7NGKDdK; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7NGKDdK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhhlJ1hYMz2xQr
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 08:46:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7AA4A60D10;
	Sat,  5 Dec 2026 21:46:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6F71F00936;
	Sat,  5 Dec 2026 21:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507193;
	bh=ASVTeKP4H0XWyn+hV/HGxdXuqRGLnqB8Hrz4uKJV8iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c7NGKDdKfif8q4ZYsTOcRaNwaJAENshTFX0KgMBd9us+dXpVaH4YenyEYZ6BuwEDb
	 HClM/6d6JbBBomxV/N8uKDcNTRYYRCpoN6dMFZyNkbCgSVwQlTDRPt06WP2/Tc7qU2
	 hx3589hyOdNWL63neAjl6Z0OCkbr6k9wZesJE2NjUO591nZSNTEdwBT1Qa6hwSbq4u
	 SXb8bxMXmySaylwxUDgcTIOVbcP8Yc3yERtXQzS9uDMHKHYs4QAkdT45hhSxqofSMy
	 nK3SHxLRRIGxGrtX9hWqMMp31MH1i8JV972QLandbhAbET2ItwHsAiUTiGHJic4+yJ
	 styyvT1ueiDTw==
Date: Sat, 5 Dec 2026 22:46:27 +0100
From: Thorsten Blum <blum@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: maddy@linux.ibm.com, npiggin@gmail.com, mpe@ellerman.id.au,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	hollisb@us.ibm.com, avi@redhat.com, yu.liu@freescale.com,
	kvm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] KVM: PPC: Fix a memory leak in kvmppc_e500_init()
Message-ID: <axSGM77Bxfcp47eV@kernel.org>
References: <20261202091701.9062-1-haoxiang_li2024@163.com>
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
In-Reply-To: <20261202091701.9062-1-haoxiang_li2024@163.com>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:17:01PM +0800, Haoxiang Li wrote:
> kvmppc_booke_init() allocates pages for the Book E exception
> handlers. If the kvm_init() call fails, kvmppc_e500_init()
> returns without freeing those pages. Free the pages on this
> error path.
> 
> Fixes: bc8080cbcc88 ("KVM: ppc: E500 core-specific code")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---

Reviewed-by: Thorsten Blum <blum@kernel.org>

