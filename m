Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7C9606A32D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 23:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=sbKYgjdl;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=GP+dxgOV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jptWL5dzYz3c01;
	Wed, 16 Dec 2026 10:27:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=121.127.44.66
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797369722;
	cv=none; b=VBba6AKWbD1B5fhj0tDpZrX3mUGIZPEeT5017nnL4i02kL7/E3gS7tH2vR8hDqJQD6n4m/TJrPaLFFwmi1FCmblgc6SspQE+Zb26aNN+MIx/ifMWwFVN8cRT3SBktecXQscFJC01lcwUwBxdwe8go5SaB15SO5RVwOH8SQm8Jtfa8Tq9idWrizHrIJxh38oQ/JTX4bTGouqpJRGo3WPHKzRBjfwKV2++vreGpG4e9mjeb5dwhdNR8OwarV6zF+MLXWqgaESvhqoirA3GYsQx/tATWXSEtFNLkNa03LR4aRhEqzJuJ/ld5r+Hr3dXWtp8HYZXVxQqzVeDI8Sf/Kot0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797369722; c=relaxed/relaxed;
	bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Hg1Isxaj2HKIDj6Gt1V1Kr3Kx+7gz0dOjIwL9Y6pngHk5wGJKkmGLE/qitQePJny2cSjFBkGTXMjCJuxdWhTijk4PQPW6yU6QGYX0KALDNBYVbsYb4t25vA7ZsAZL91uKpjBxU/hFDheJC2Jhf7jRMHxzQzFCp391hKhAWlaQ/2H35le4u1JQAE6RfQMyVB7eNBsm4zWjNIHgcUqNUxgnraeqLWCiOuiLRF/hKGBa8RX4Ris328qBwr9p/qkOifkdiGSO3KoUoA4D21OYOX0BlWM0RdoKVyg+ig1kRrlZYlhb6mh6wjTxKtiMqjxHlM7uiRCVNiCuwbgzXnaEz+6Cg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc; dkim=pass (1024-bit key; unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=sbKYgjdl; dkim=pass (1024-bit key; secure) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=GP+dxgOV; dkim-atps=neutral; spf=pass (client-ip=121.127.44.66; helo=smtp.forwardemail.net; envelope-from=srs0=8d79=kd=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc; receiver=lists.ozlabs.org) smtp.mailfrom=fe-bounces.maintainer.cc
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=maintainer.cc
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=sbKYgjdl;
	dkim=pass (1024-bit key; secure) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=GP+dxgOV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=fe-bounces.maintainer.cc (client-ip=121.127.44.66; helo=smtp.forwardemail.net; envelope-from=srs0=8d79=kd=maintainer.cc=lyude.paul@fe-bounces.maintainer.cc; receiver=lists.ozlabs.org)
X-Greylist: delayed 138 seconds by postgrey-1.37 at boromir; Wed, 16 Dec 2026 08:22:01 AEDT
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqkK3440z2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:22:01 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1797369719;
 bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
 b=sbKYgjdlI439l864u2/4QpPnrZw8XTHkJXKfs4KFDKC9uiT38+up4trxeSZ4c17RRhBb4jjoB
 qVrhk+2qXFqFZNoLuHIXzXQCSSw5UfoHcAdM/2bO9/XobXaeoy7EoRpsUoR3wBEcHxNMqwYQ+I7
 41QDBK7XlQGM5BrTHt+hNio=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1797369719;
 bh=wOScNLtcTW0VpoS88rH8M0bFH2wN89d/naRu5ueVzDQ=;
 b=GP+dxgOVf8dKxLoLiwZtvNxORhln3vlUPZJvTCTL1gbWj4/dff+4MyU0zMCBaI9GpifMuNgHA
 TnS0Xe1MNObPhow9gHCBnyODO1WSN2rcRiA1fEiW29TacsHIx6By31bqPTLFBrJz/7HbhSn0y6Y
 1MkdJH/3Ow+/el4s6yhHbLA=
CFBL-Feedback-ID: 6b21aee92be0fd2ce6f4b10e:0d50f741939fdca22cf5b13dcdda4614
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b21aee92be0fd2ce6f4b10e
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.52
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
Subject: Re: [PATCH 0/2] drm/nouveau/dispnv04: Support PMU sleep on the iMac
 G4
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Matt Turner <mattst88@gmail.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>, Ben Skeggs
 <bskeggs@nvidia.com>
Cc: linuxppc-dev@lists.ozlabs.org, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org
Date: Tue, 15 Dec 2026 16:19:36 -0500
In-Reply-To: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
References: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the whole series:

Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>

I can't test this locally, so I'll trust you on this one :). I need to
figure out how we're going to get this into drm-misc-next though if
it's got a dep on powerpc

On Thu, 2026-11-19 at 16:26 -0500, Matt Turner wrote:
> With nouveau, the iMac G4 (PowerMac6,1, NV34M) only offers s2idle,
> and
> when PMU sleep is forced on, the panel stays dark after resume.
>=20
> The dark panel happens because the VBIOS init tables, which nouveau
> runs on every resume, reset the backlight PWM that Open Firmware set
> up. Patch 1 saves and restores it.
>=20
> PMU sleep is missing because boards flagged PMAC_MB_MAY_SLEEP need
> the
> video driver to call PMAC_FTR_DEVICE_CAN_WAKE, as radeonfb and
> aty128fb do. Patch 2 makes that call for the NV34M.
>=20
> With CONFIG_STRICT_KERNEL_RWX=3Dy, PMU sleep also needs
> "powerpc/powermac:
> Fix low_sleep_handler with STRICT_KERNEL_RWX", which goes through the
> powerpc tree. The testing here included it.
>=20
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> Matt Turner (2):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/nouveau/dispnv04: Restore Apple backli=
ght PWM on resume
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drm/nouveau/dispnv04: Allow PMU sleep on i=
Mac G4 with NV34M
>=20
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/dfp.c=C2=A0 |=C2=A0 6 +----
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/disp.c | 41
> +++++++++++++++++++++++++++++++++
> =C2=A0drivers/gpu/drm/nouveau/dispnv04/disp.h |=C2=A0 2 ++
> =C2=A03 files changed, 44 insertions(+), 5 deletions(-)
> ---
> base-commit: 8e2afcd2b57990465f132367fd8fdc2e55c1adad
> change-id: 20261119-nouveau-pmac-sleep-c54e062bc2e7
>=20
> Best regards,
> --=C2=A0=20
> Matt Turner <mattst88@gmail.com>

