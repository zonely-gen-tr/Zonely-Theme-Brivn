[% server:prepare_widgetsbytype_sliders_broadcastrows_catrows_catmap %]
[% server:if_not_empty_sliders %]
    <section class="developer-hero-section">
        <div class="container-xxl">
            <div id="zonelyHeroSlider" data-zonely-carousel class="carousel slide brivn-slider" data-bs-ride="carousel" data-bs-interval="6500">
                <div class="carousel-inner">

                    [% server:loop_sliders_as_index_item_primary %]

                        [% server:prepare_imagepath %]
                        <div class="carousel-item[% server:value_index %]">
                            <article class="brivn-slide">
                                <img class="zn-slide-bg"
                                    src="[% server:value_imagepath_source %]"
                                    alt="[% server:value_item_name_alt_text %]"
                                    width="1296"
                                    height="300"
                                    [% server:value_index_primary %]
                                    decoding="async">

                                <div class="brivn-slide-caption">

                                    [% server:if_not_empty_item_name %]
                                        [% server:value_index_tertiary %]
                                        [% server:value_item_name %]
                                        [% server:value_index_alternate %]

                                    [% server:end_not_empty_item_name %]

                                    [% server:if_not_empty_item_content %]
                                        <div class="brivn-slide-description">[% server:value_item_content %]</div>

                                    [% server:end_not_empty_item_content %]
                                </div>
                            </article>
                        </div>

                    [% server:end_sliders_as_index_item_primary %]
                </div>

                [% server:if_count_sliders %]<div class="brivn-slide-controls">
                    <button class="carousel-control-prev" type="button" data-bs-target="#zonelyHeroSlider" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">[% text:previous %]</span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#zonelyHeroSlider" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="visually-hidden">[% text:next_alternate %]</span>
                    </button>

                <div class="carousel-indicators">

                    [% server:loop_sliders_as_index_item %]
                        <button type="button"
                            data-bs-target="#zonelyHeroSlider"
                            data-bs-slide-to="[% server:value_index_slide_index %]"
                            class="[% server:value_index_css_class %]"
                            aria-current="[% server:value_index_aria_current %]"
                            aria-label="[% server:value_item_name_aria_label %]"></button>

                    [% server:end_sliders_as_index_item %]
                </div></div>[% server:end_count_sliders %]
            </div>
        </div>
    </section>

[% server:end_not_empty_sliders %]




<main class="zn-main brivn-home-main py-4" data-zonely-home-main>
    <div class="container-xxl">
        <div class="developer-home-layout row g-4" data-zonely-sticky-grid>
            <section class="developer-home-main col-12 col-lg-8" data-zonely-sticky-feed>

                [% server:if_iswidgetactive_announcements %]
                    <div class="announcement-grid row row-cols-1 g-3" id="announcementGrid">

                        [% server:prepare_visiblebroadcastindex %]

                        [% server:loop_broadcastrows_as_getbroadcasts %]

                            [% server:prepare_rawtimeout_isscheduled_timeoutts_isfirstbroadcast_visiblebroadcastindex_catid %]
        <div class="col" data-announcement-item>
            <article class="card announcement-card brivn-announcement h-100 overflow-hidden">
                <a class="announcement-image" href="/broadcast/[% server:value_getbroadcasts_id_url %]/[% server:value_getbroadcasts_slug_url %]">
                    <img src="[% server:value_imagepath %]" width="640" height="360"
                        alt="[% server:value_getbroadcasts_title_alt_text %]" loading="[% server:value_isfirstbroadcast %]"
                        [% server:value_isfirstbroadcast_primary %] decoding="async">
                    [% server:if_cat %]
                        <span class="announcement-badge" style="background:[% server:value_cat_color %]">[% server:value_cat_name %]</span>
                    [% server:end_cat %]
                </a>
                <div class="card-body announcement-body d-flex flex-column">
                    <h3 class="announcement-title">[% server:value_getbroadcasts_title %]</h3>
                    <p class="announcement-text">[% server:value_getbroadcasts_content %]</p>
                    <header class="announcement-meta d-flex flex-wrap align-items-center justify-content-between gap-2 mb-2">
                        <span class="announcement-date"><i data-feather="calendar"></i> [% server:value_getbroadcasts_created_kick %]</span>
                        <div class="announcement-stats d-inline-flex align-items-center gap-3"><span class="d-inline-flex align-items-center gap-1" title="[% text:views %]">
            <i data-feather="eye" aria-hidden="true" data-zonely-home-stat></i>
            <span class="visually-hidden">[% text:views %]</span>
            <span class="announcement-views">[% server:value_getbroadcasts_views %]</span>
        </span><span class="d-inline-flex align-items-center gap-1" title="[% text:comment %]">
            <i data-feather="message-circle" aria-hidden="true" data-zonely-home-stat></i>
            <span class="visually-hidden">[% text:comment %]</span>
            <span class="announcement-comments">[% server:value_getbroadcasts_commentscount %]</span>
        </span></div>
                    </header>
                    <footer class="d-flex justify-content-end mt-auto pt-3">
                        <a href="/broadcast/[% server:value_getbroadcasts_id %]/[% server:value_getbroadcasts_slug %]" class="btn btn-zonely">
                            [% text:read_more %] <i data-feather="arrow-right" data-zonely-home-stat aria-hidden="true"></i>
                        </a>
                    </footer>
                </div>
            </article>
        </div>

[% server:end_broadcastrows_as_getbroadcasts %]
                    </div>

                    <nav hidden class="announcement-pagination-wrap" aria-label="[% text:announcement_pages %]">
                        <span class="announcement-pagination-count" id="announcementPaginationCount"></span>
                        <ul class="announcement-pagination pagination pagination-sm mb-0" id="announcementPagination"></ul>
                    </nav>

                [% server:end_iswidgetactive_announcements %]
            [% server:community_home_wide_widgets %]
</section>

            <aside class="brivn-sales-column col-12 col-lg-4">
                    [% server:if_iswidgetactive_top_credit_loaders %]
                        <section class="card brivn-top-credit-card">
                            <div class="card-header"><h2 class="card-title h6 mb-0">[% server:text_top_total_credit_loaders %]</h2></div>
                            <div class="card-body">
                                [% server:prepare_mvcfragmentvars_tertiary %]
                                [% server:if_topcreditrows %]
                                    <div class="brivn-credit-podium brivn-home-podium is-top-credit" data-zonely-list="top-credit-loaders">
                                        [% server:loop_topcreditrows_as_index_row %]
                                            <div class="brivn-credit-podium-item">
                                                <div class="podium-avatar"><img src="[% server:value_dovra_credit_avatar %]" alt="" width="52" height="52" loading="lazy" decoding="async"></div>
                                                <div class="podium-name"><span>[% server:value_row_user_id_primary %]</span></div>
                                                <div class="podium-amount">[% server:value_row_totalprice %]</div>
                                                <div class="podium-base"><span>[% server:value_index_detail %]</span></div>
                                            </div>
                                        [% server:end_topcreditrows_as_index_row %]
                                    </div>
                                [% server:else_topcreditrows %]
                                    <div class="zn-sidebar-table-empty">[% text:data_not_found_alert %]</div>
                                [% server:end_topcreditrows %]
                            </div>
                        </section>
                    [% server:end_prepare_mvcfragmentvars_tertiary %]

                    [% server:if_iswidgetactive_last_credit_loaders %]
                        <section class="card">
                            <div class="card-header"><h2 class="card-title h6 mb-0">[% server:text_latest_credit_loaders %]</h2></div>
                            <div class="card-body">
                                [% server:prepare_mvcfragmentvars_primary %]
                                [% server:if_lastcreditrows %]
                                    <div class="brivn-credit-podium brivn-home-podium is-last-credit" data-zonely-list="last-credit-loaders">
                                        [% server:loop_lastcreditrows_as_row %]
                                            <div class="brivn-credit-podium-item">
                                                <div class="podium-avatar"><img src="[% server:value_dovra_credit_avatar %]" alt="" width="52" height="52" loading="lazy" decoding="async"></div>
                                                <div class="podium-name"><span>[% server:value_row_user_id %]</span></div>
                                                <div class="podium-amount">[% server:value_row_price %]</div>
                                                <div class="podium-base"><span></span></div>
                                            </div>
                                        [% server:end_lastcreditrows_as_row %]
                                    </div>
                                [% server:else_lastcreditrows %]
                                    <div class="zn-sidebar-table-empty">[% text:data_not_found_alert %]</div>
                                [% server:end_lastcreditrows %]
                            </div>
                        </section>
                    [% server:end_prepare_mvcfragmentvars_primary %]

                    [% server:if_iswidgetactive_last_orders %]
                        <section class="card">
                            <div class="card-header"><h2 class="card-title h6 mb-0">[% text:latest_orders %]</h2></div>
                            <div class="card-body">
                                [% server:prepare_mvcfragmentvars %]
                                [% server:if_lastordersrows %]
                                    <div class="brivn-credit-podium brivn-home-podium is-last-order" data-zonely-list="last-orders">
                                        [% server:loop_lastordersrows_as_row %]
                                            [% server:prepare_displaylabel_mvcfragmentvars_versionrow_plugindata_order %]
                                            <div class="brivn-credit-podium-item">
                                                <div class="podium-avatar"><img src="[% server:value_dovra_order_avatar %]" alt="" width="52" height="52" loading="lazy" decoding="async"></div>
                                                <div class="podium-name"><span>[% server:value_userid %]</span></div>
                                                <div class="podium-amount" title="[% server:value_orderlabel_title %]">[% server:value_orderlabel %]</div>
                                                <div class="podium-base"><span></span></div>
                                            </div>
                                        [% server:end_lastordersrows_as_row %]
                                    </div>
                                [% server:else_lastordersrows %]
                                    <div class="zn-sidebar-table-empty">[% text:data_not_found_alert %]</div>
                                [% server:end_lastordersrows %]
                            </div>
                        </section>
                    [% server:end_prepare_mvcfragmentvars %]
                [% server:community_home_short_widgets %]
</aside>
        </div>
    </div>

    [% script "Scripts/Main/main.home.php" bundle="announcement-pagination" config="pages_main_main_home_announcement_pagination"  %]

[% server:community_home_widgets %]
</main>

[% script "Scripts/Main/sticky-feed.php" bundle="sticky-feed" %]
